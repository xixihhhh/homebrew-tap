#!/usr/bin/env python3
"""Check each installed URL and pinned SHA-256 against its public release."""
from pathlib import Path
from functools import lru_cache
import re
import json
import os
import runpy
import time
import urllib.request

ROOT = Path(__file__).resolve().parents[1]
FORMULA_SYNC = runpy.run_path(str(ROOT / "scripts/sync_formulas.py"))
FORMULAS = FORMULA_SYNC["TARGETS"]
CASKS = runpy.run_path(str(ROOT / "scripts/sync_casks.py"))["TARGETS"]


@lru_cache(maxsize=None)
def assets(project, tag):
    headers = {"Accept": "application/vnd.github+json"}
    token = os.environ.get("GITHUB_TOKEN")
    if token:
        headers["Authorization"] = "Bearer " + token
    url = f"https://api.github.com/repos/xixihhhh/{project}/releases/tags/{tag}"
    for attempt in range(3):
        try:
            with urllib.request.urlopen(urllib.request.Request(url, headers=headers), timeout=25) as res:
                data = json.load(res)
            break
        except OSError:
            if attempt == 2:
                raise
            time.sleep(1 + attempt)
    if data["draft"] or data["prerelease"] or data["tag_name"] != tag:
        raise ValueError(f"{project}: not a stable release")
    return {a["browser_download_url"]: a.get("digest") for a in data["assets"]}


def verify(target, kind):
    slug = target[kind]
    subdir = "Formula" if kind == "formula" else "Casks"
    text = (ROOT / subdir / f"{slug}.rb").read_text()
    version = re.search(r'^\s*version "([^"]+)"', text, re.M)
    if kind == "cask":
        text = text.replace("#{arch}", "arm64").replace("#{version}", version[1])
    matches = re.findall(r'^\s*url "([^"]+)"', text, re.M)
    checksums = re.findall(r'^\s*sha256 "([0-9a-f]{64})"', text, re.M)
    names = [p["asset_template"] for p in target["platforms"]] if "platforms" in target else [target["asset_template"]]
    expected_count = len(names) + int(target.get("npm_lock", False))
    if not len(matches) == len(checksums) == expected_count:
        raise ValueError(f"{slug}: missing URL or digest")
    tag = re.search(r'/releases/download/(v[0-9.]+)/', matches[0])[1]
    if target.get("npm_lock"):
        expected = FORMULA_SYNC["npm_lock"](target["repo"], tag)
        if (matches.pop(), checksums.pop()) != expected:
            raise ValueError(f"{slug}: dependency lock does not match the release tag")
        print(slug, tag, "npm lock verified")
    if version and tag != "v" + version[1]:
        raise ValueError(f"{slug}: tag disagrees with version")
    wanted = {f"https://github.com/xixihhhh/{slug}/releases/download/{tag}/" + f.format(version=tag[1:]) for f in names}
    if set(matches) != wanted:
        raise ValueError(f"{slug}: package URLs disagree with sync targets")
    for address, sha in zip(matches, checksums):
        if assets(slug, tag).get(address) != "sha256:" + sha:
            raise ValueError(f"{slug}: release digest mismatch for {address}")
    print(slug, tag, len(matches), "verified")


for folder, targets, key in [("Formula", FORMULAS, "formula"), ("Casks", CASKS, "cask")]:
    if {p.stem for p in (ROOT / folder).glob("*.rb")} != {t[key] for t in targets}:
        raise ValueError(f"{folder}: files and sync targets do not match")
    for target in targets:
        verify(target, key)
