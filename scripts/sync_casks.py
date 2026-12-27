#!/usr/bin/env python3
"""Sync Homebrew Casks with latest GitHub Releases for xixihhhh/clipforge and xixihhhh/hotclip.

Zero third-party dependencies. Uses GitHub Release asset `digest` (sha256:...) first,
with an optional streaming download fallback when `digest` is absent.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import os
import re
import sys
import time
import urllib.error
import urllib.request
from pathlib import Path
from typing import Dict, List, Optional, Tuple

ROOT = Path(__file__).resolve().parent.parent
CASKS_DIR = ROOT / "Casks"
SHA256_RE = re.compile(r"^[0-9a-f]{64}$")

TARGETS = [
    {
        "cask": "clipforge",
        "repo": "xixihhhh/clipforge",
        "asset_template": "ClipForge-{version}-arm64.dmg",
    },
    {
        "cask": "hotclip",
        "repo": "xixihhhh/hotclip",
        "asset_template": "HotClip-{version}-mac-arm64.dmg",
    },
]


def github_headers() -> Dict[str, str]:
    headers = {
        "Accept": "application/vnd.github+json",
        "User-Agent": "xixihhhh-homebrew-tap-sync/1.0",
        "X-GitHub-Api-Version": "2022-11-28",
    }
    token = os.environ.get("GH_TOKEN") or os.environ.get("GITHUB_TOKEN")
    if token:
        headers["Authorization"] = f"Bearer {token.strip()}"
    return headers


def fetch_latest_release(repo: str) -> Dict:
    url = f"https://api.github.com/repos/{repo}/releases/latest"
    req = urllib.request.Request(url, headers=github_headers())
    for attempt in range(4):
        try:
            with urllib.request.urlopen(req, timeout=30) as resp:
                release = json.load(resp)
            break
        except urllib.error.URLError:
            if attempt == 3:
                raise
            time.sleep(2 ** attempt)
    tag = release.get("tag_name", "")
    if release.get("draft") or release.get("prerelease") or not re.fullmatch(r"v[0-9]+\.[0-9]+\.[0-9]+", tag):
        raise ValueError(f"Expected a stable vX.Y.Z release for {repo}")
    for asset in release["assets"]:
        expected = f"https://github.com/{repo}/releases/download/{tag}/{asset['name']}"
        if asset.get("browser_download_url") != expected or asset.get("state") != "uploaded":
            raise ValueError(f"Unexpected release asset for {repo} {tag}")
    return release


def compute_remote_sha256(url: str) -> str:
    req = urllib.request.Request(url, headers={"User-Agent": "xixihhhh-homebrew-tap-sync/1.0"})
    digest = hashlib.sha256()
    with urllib.request.urlopen(req, timeout=300) as resp:
        while True:
            chunk = resp.read(1024 * 1024)
            if not chunk:
                break
            digest.update(chunk)
    return digest.hexdigest()


def extract_sha256(asset: Dict, allow_download: bool) -> str:
    raw_digest = asset.get("digest") or ""
    if isinstance(raw_digest, str) and raw_digest.startswith("sha256:"):
        candidate = raw_digest.split(":", 1)[1].strip().lower()
        if SHA256_RE.match(candidate):
            return candidate
    if allow_download:
        download_url = asset.get("browser_download_url")
        if download_url:
            print(f"  [fallback] computing sha256 by streaming {asset['name']}...", file=sys.stderr)
            return compute_remote_sha256(download_url)
    raise RuntimeError(
        f"Asset {asset.get('name')} has no valid sha256 digest in GitHub API response"
    )


def update_cask_file(path: Path, new_version: str, new_sha256: str, dry_run: bool) -> Tuple[bool, str, str]:
    content = path.read_text(encoding="utf-8")
    ver_match = re.search(r'^(\s*version\s+")([^"]+)(")', content, flags=re.MULTILINE)
    sha_match = re.search(r'^(\s*sha256\s+")([0-9a-fA-F]{64})(")', content, flags=re.MULTILINE)
    if not ver_match or not sha_match:
        raise RuntimeError(f"Could not find version/sha256 lines in {path}")

    old_version = ver_match.group(2)
    old_sha256 = sha_match.group(2).lower()
    if old_version == new_version and old_sha256 == new_sha256:
        return False, old_version, old_sha256

    updated = re.sub(
        r'^(\s*version\s+")([^"]+)(")',
        rf"\g<1>{new_version}\g<3>",
        content,
        count=1,
        flags=re.MULTILINE,
    )
    updated = re.sub(
        r'^(\s*sha256\s+")([0-9a-fA-F]{64})(")',
        rf"\g<1>{new_sha256}\g<3>",
        updated,
        count=1,
        flags=re.MULTILINE,
    )
    if not dry_run:
        path.write_text(updated, encoding="utf-8")
    return True, old_version, old_sha256


def write_github_output(updates: List[str]) -> None:
    output_path = os.environ.get("GITHUB_OUTPUT")
    if not output_path:
        return
    with open(output_path, "a", encoding="utf-8") as fh:
        fh.write(f"changed={'true' if updates else 'false'}\n")


def main() -> int:
    parser = argparse.ArgumentParser(description="Sync Homebrew Casks from GitHub Releases")
    parser.add_argument("--dry-run", action="store_true", help="Check releases without writing files")
    parser.add_argument(
        "--no-download-fallback",
        action="store_true",
        help="Fail instead of downloading the DMG when GitHub API digest is missing",
    )
    args = parser.parse_args()

    updates: List[str] = []
    for target in TARGETS:
        cask_name = target["cask"]
        repo = target["repo"]
        cask_path = CASKS_DIR / f"{cask_name}.rb"
        if not cask_path.exists():
            print(f"[error] missing cask file: {cask_path}", file=sys.stderr)
            return 1

        try:
            release = fetch_latest_release(repo)
        except urllib.error.URLError as exc:
            print(f"[error] failed to fetch latest release for {repo}: {exc}", file=sys.stderr)
            return 1

        tag = release["tag_name"]
        version = tag[1:]

        expected_name = target["asset_template"].format(version=version)
        assets = release.get("assets") or []
        asset: Optional[Dict] = next((a for a in assets if a.get("name") == expected_name), None)
        if not asset:
            print(
                f"[warn] {repo} {tag} missing expected asset {expected_name}; skipping update",
                file=sys.stderr,
            )
            continue

        sha256 = extract_sha256(asset, allow_download=not args.no_download_fallback)
        changed, old_ver, _ = update_cask_file(cask_path, version, sha256, dry_run=args.dry_run)
        if changed:
            prefix = "[dry-run] would update" if args.dry_run else "[updated]"
            print(f"{prefix} {cask_name}: {old_ver} -> {version} ({sha256[:12]}...)")
            updates.append(f"{cask_name} {version}")
        else:
            print(f"[ok] {cask_name} is already up to date ({version})")

    write_github_output(updates)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
