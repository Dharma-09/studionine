#!/usr/bin/env python3
"""Bring every cask up to its app's newest GitHub release.

For each cask in Casks/, read its download URL, find the newest published
release on GitHub, and if it is newer than the cask's version, update the
version and sha256 (taken from the release asset's digest, or by downloading
it). Then `brew upgrade` offers the new version.

    python3 scripts/bump_casks.py            # update files in place
    python3 scripts/bump_casks.py --dry-run  # only report

Needs the `gh` CLI, signed in (GH_TOKEN in GitHub Actions). Prints one line
per updated cask as "UPDATED<tab><Name> <version><tab>(was ...)", for the commit message.
"""
import hashlib
import json
import re
import subprocess
import sys
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
URL_RE = re.compile(
    r'url "https://github\.com/(?P<owner>[^/]+)/(?P<repo>[^/]+)/releases/download/'
    r'(?P<tag>[^/"]*#\{version\}[^/"]*)/(?P<asset>[^"]*#\{version\}[^"]*)"'
)


def gh_json(path):
    out = subprocess.run(["gh", "api", path], check=True, capture_output=True, text=True).stdout
    return json.loads(out)


def version_key(v):
    return tuple(int(p) if p.isdigit() else 0 for p in re.split(r"[.\-]", v))


def releases(owner, repo, cache={}):
    key = f"{owner}/{repo}"
    if key not in cache:
        items, page = [], 1
        while True:
            batch = gh_json(f"repos/{owner}/{repo}/releases?per_page=100&page={page}")
            items += batch
            if len(batch) < 100:
                break
            page += 1
        cache[key] = [r for r in items if not r.get("draft") and not r.get("prerelease")]
    return cache[key]


def newest(owner, repo, tag_template):
    """Newest (version, release) whose tag matches the cask's tag pattern."""
    prefix, suffix = tag_template.split("#{version}")
    pattern = re.compile("^" + re.escape(prefix) + r"(\d+(?:\.\d+)+)" + re.escape(suffix) + "$")
    best = None
    for r in releases(owner, repo):
        m = pattern.match(r["tag_name"])
        if m and (best is None or version_key(m.group(1)) > version_key(best[0])):
            best = (m.group(1), r)
    return best


def sha256_of(release, asset_name):
    for a in release.get("assets", []):
        if a["name"] == asset_name:
            digest = a.get("digest") or ""
            if digest.startswith("sha256:"):
                return digest.split(":", 1)[1]
            h = hashlib.sha256()
            with urllib.request.urlopen(a["browser_download_url"]) as resp:
                for chunk in iter(lambda: resp.read(1 << 20), b""):
                    h.update(chunk)
            return h.hexdigest()
    return None


def main():
    dry = "--dry-run" in sys.argv
    failures = 0
    for cask in sorted((ROOT / "Casks").glob("*.rb")):
        text = cask.read_text()
        m = URL_RE.search(text)
        cur = re.search(r'^  version "([^"]+)"', text, re.M)
        name = re.search(r'^  name "([^"]+)"', text, re.M)
        label = name.group(1) if name else cask.stem
        if not m or not cur:
            print(f"skip    {cask.name}: no GitHub release URL")
            continue
        try:
            found = newest(m["owner"], m["repo"], m["tag"])
        except subprocess.CalledProcessError as e:
            print(f"error   {cask.name}: {e.stderr.strip()}")
            failures += 1
            continue
        if not found:
            print(f"skip    {cask.name}: no matching release")
            continue
        version, release = found
        if version_key(version) <= version_key(cur.group(1)):
            print(f"current {cask.name} {cur.group(1)}")
            continue
        asset = m["asset"].replace("#{version}", version)
        sha = sha256_of(release, asset)
        if not sha:
            print(f"wait    {cask.name}: {version} has no {asset} yet")
            continue
        print(f"UPDATED\t{label} {version}\t(was {cur.group(1)})")
        if not dry:
            text = re.sub(r'^  version "[^"]+"', f'  version "{version}"', text, count=1, flags=re.M)
            text = re.sub(r'^  sha256 "[0-9a-f]{64}"', f'  sha256 "{sha}"', text, count=1, flags=re.M)
            cask.write_text(text)
    return 1 if failures else 0


if __name__ == "__main__":
    sys.exit(main())
