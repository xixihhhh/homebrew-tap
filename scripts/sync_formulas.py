#!/usr/bin/env python3
"""Sync Homebrew Formulas with latest GitHub Releases.

Supports both multi-platform binary formulas (e.g. xixihhhh/muxgate) and
single-tarball Node CLI formulas (xixihhhh/nodereel, xixihhhh/screenforge,
xixihhhh/mcptape, xixihhhh/uiproof, xixihhhh/cutbridge, xixihhhh/taskproof,
xixihhhh/revcut, xixihhhh/beatdeck, xixihhhh/cutstudio, xixihhhh/dubforge,
xixihhhh/orbitreel).

Zero third-party dependencies. Reads the configured SHA256SUMS or SHA256SUMS.txt file when present,
falling back to GitHub Release asset `digest` (sha256:...) or streaming download.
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
FORMULAS_DIR = ROOT / "Formula"
SHA256_RE = re.compile(r"^[0-9a-f]{64}$")

TARGETS = [
    {
        "formula": "taskproof",
        "kind": "npm-tarball",
        "repo": "xixihhhh/taskproof",
        "checksums_asset": "SHA256SUMS",
        "asset_template": "taskproof-{version}.tgz",
        "npm_lock": True,
    },
    {
        "formula": "revcut",
        "kind": "npm-tarball",
        "repo": "xixihhhh/revcut",
        "asset_template": "revcut-{version}.tgz",
    },
    {
        "formula": "nodereel",
        "kind": "npm-tarball",
        "repo": "xixihhhh/nodereel",
        "checksums_asset": "SHA256SUMS.txt",
        "asset_template": "nodereel-{version}.tgz",
    },
    {
        "formula": "screenforge",
        "kind": "npm-tarball",
        "repo": "xixihhhh/screenforge",
        "checksums_asset": "SHA256SUMS.txt",
        "asset_template": "screenforge-{version}.tgz",
    },
    {
        "formula": "muxgate",
        "kind": "multi-platform",
        "repo": "xixihhhh/muxgate",
        "checksums_asset": "SHA256SUMS.txt",
        "platforms": [
            {"key": "darwin_arm64", "asset_template": "muxgate_{version}_darwin_arm64.tar.gz"},
            {"key": "darwin_amd64", "asset_template": "muxgate_{version}_darwin_amd64.tar.gz"},
            {"key": "linux_arm64", "asset_template": "muxgate_{version}_linux_arm64.tar.gz"},
            {"key": "linux_amd64", "asset_template": "muxgate_{version}_linux_amd64.tar.gz"},
        ],
    },
    {
        "formula": "mcptape",
        "kind": "npm-tarball",
        "repo": "xixihhhh/mcptape",
        "asset_template": "mcptape-{version}.tgz",
    },
    {
        "formula": "uiproof",
        "kind": "npm-tarball",
        "repo": "xixihhhh/uiproof",
        "asset_template": "uiproof-{version}.tgz",
    },
    {
        "formula": "cutbridge",
        "kind": "npm-tarball",
        "repo": "xixihhhh/cutbridge",
        "asset_template": "cutbridge-{version}.tgz",
    },
    {
        "formula": "beatdeck",
        "kind": "npm-tarball",
        "repo": "xixihhhh/beatdeck",
        "checksums_asset": "SHA256SUMS.txt",
        "asset_template": "beatdeck-{version}.tgz",
    },
    {
        "formula": "cutstudio",
        "kind": "npm-tarball",
        "repo": "xixihhhh/cutstudio",
        "checksums_asset": "SHA256SUMS.txt",
        "asset_template": "cutstudio-{version}.tgz",
    },
    {
        "formula": "dubforge",
        "kind": "npm-tarball",
        "repo": "xixihhhh/dubforge",
        "checksums_asset": "SHA256SUMS.txt",
        "asset_template": "dubforge-{version}.tgz",
    },
    {
        "formula": "orbitreel",
        "kind": "npm-tarball",
        "repo": "xixihhhh/orbitreel",
        "checksums_asset": "SHA256SUMS.txt",
        "asset_template": "orbitreel-{version}.tgz",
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


def fetch_text(url: str) -> str:
    req = urllib.request.Request(url, headers={"User-Agent": "xixihhhh-homebrew-tap-sync/1.0"})
    for attempt in range(4):
        try:
            with urllib.request.urlopen(req, timeout=30) as resp:
                return resp.read().decode("utf-8")
        except urllib.error.URLError:
            if attempt == 3:
                raise
            time.sleep(2 ** attempt)


def parse_checksums(text: str) -> Dict[str, str]:
    result: Dict[str, str] = {}
    for line in text.splitlines():
        parts = line.strip().split()
        if len(parts) >= 2:
            digest = parts[0].strip().lower()
            filename = parts[-1].lstrip("*")
            if SHA256_RE.match(digest):
                result[filename] = digest
    return result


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


def extract_sha256(
    asset: Dict, checksums: Dict[str, str], allow_download: bool
) -> str:
    name = asset.get("name") or ""
    if name in checksums:
        if asset.get("digest") and asset["digest"] != "sha256:" + checksums[name]:
            raise ValueError(f"Release checksum disagrees with the GitHub digest for {name}")
        return checksums[name]

    raw_digest = asset.get("digest") or ""
    if isinstance(raw_digest, str) and raw_digest.startswith("sha256:"):
        candidate = raw_digest.split(":", 1)[1].strip().lower()
        if SHA256_RE.match(candidate):
            return candidate

    if allow_download:
        download_url = asset.get("browser_download_url")
        if download_url:
            print(f"  [fallback] computing sha256 by streaming {name}...", file=sys.stderr)
            return compute_remote_sha256(download_url)

    raise RuntimeError(f"Asset {name} has no valid sha256 digest in SHA256SUMS or GitHub API")


def update_multi_platform_formula(
    path: Path,
    new_version: str,
    platform_updates: Dict[str, Tuple[str, str]],
    dry_run: bool,
) -> Tuple[bool, str]:
    content = path.read_text(encoding="utf-8")
    ver_match = re.search(r'^(\s*version\s+")([^"]+)(")', content, flags=re.MULTILINE)
    if not ver_match:
        raise RuntimeError(f"Could not find version line in {path}")
    old_version = ver_match.group(2)

    updated = re.sub(
        r'^(\s*version\s+")([^"]+)(")',
        rf"\g<1>{new_version}\g<3>",
        content,
        count=1,
        flags=re.MULTILINE,
    )

    for platform_key, (new_url, new_sha) in platform_updates.items():
        pattern = re.compile(
            rf'^(\s*url\s+")https://github\.com/[^"]+_{re.escape(platform_key)}\.tar\.gz(")\n'
            rf'(\s*sha256\s+")[0-9a-fA-F]{{64}}(")',
            flags=re.MULTILINE,
        )
        updated, count = pattern.subn(
            rf"\g<1>{new_url}\g<2>\n\g<3>{new_sha}\g<4>",
            updated,
            count=1,
        )
        if count != 1:
            raise RuntimeError(
                f"Could not locate url/sha256 block for platform '{platform_key}' in {path}"
            )

    if updated == content:
        return False, old_version

    if not dry_run:
        path.write_text(updated, encoding="utf-8")
    return True, old_version


def npm_lock(repo: str, tag: str) -> Tuple[str, str]:
    """Use the dependency graph committed alongside this release, including integrity pins."""
    if not re.fullmatch(r"v[0-9]+\.[0-9]+\.[0-9]+", tag):
        raise ValueError(f"Unexpected npm lock tag: {tag}")
    url = f"https://raw.githubusercontent.com/{repo}/{tag}/package-lock.json"
    raw = fetch_text(url)
    lock = json.loads(raw)
    packages = lock["packages"]
    if packages[""]["name"] != repo.split("/")[-1] or packages[""]["version"] != tag[1:]:
        raise ValueError(f"Wrong lockfile project or version at {url}")
    for name, entry in packages.items():
        if name and not entry.get("dev") and (
            not entry.get("resolved", "").startswith("https://registry.npmjs.org/")
            or not entry.get("integrity", "").startswith("sha512-")
        ):
            raise ValueError(f"Missing locked npm origin or integrity for {name}")
    return url, hashlib.sha256(raw.encode("utf-8")).hexdigest()


def update_npm_tarball_formula(
    path: Path,
    new_url: str,
    new_sha: str,
    dry_run: bool,
    lock: Optional[Tuple[str, str]] = None,
) -> Tuple[bool, str]:
    content = path.read_text(encoding="utf-8")
    url_match = re.search(r'^(\s*url\s+")([^"]+)(")', content, flags=re.MULTILINE)
    if not url_match:
        raise RuntimeError(f"Could not find url line in {path}")
    old_url = url_match.group(2)
    old_ver_match = re.search(r"-([0-9]+\.[0-9]+\.[0-9]+)\.tgz$", old_url)
    old_version = old_ver_match.group(1) if old_ver_match else old_url

    pattern = re.compile(
        r'^(\s*url\s+")https://github\.com/[^"]+\.tgz(")\n'
        r'(\s*sha256\s+")[0-9a-fA-F]{64}(")',
        flags=re.MULTILINE,
    )
    updated, count = pattern.subn(
        rf"\g<1>{new_url}\g<2>\n\g<3>{new_sha}\g<4>",
        content,
        count=1,
    )
    if count != 1:
        raise RuntimeError(f"Could not locate .tgz url/sha256 block in {path}")
    if lock:
        lock_url, lock_sha = lock
        updated, count = re.subn(
            r'(resource "npm-lock" do\s+url ")[^"]+("\s+sha256 ")[0-9a-f]{64}(")',
            rf"\g<1>{lock_url}\g<2>{lock_sha}\g<3>",
            updated,
        )
        if count != 1:
            raise RuntimeError(f"Expected one npm-lock resource in {path}")

    if updated == content:
        return False, old_version

    if not dry_run:
        path.write_text(updated, encoding="utf-8")
    return True, old_version


def write_github_output(updates: List[str]) -> None:
    output_path = os.environ.get("GITHUB_OUTPUT")
    if not output_path:
        return
    with open(output_path, "a", encoding="utf-8") as fh:
        fh.write(f"changed={'true' if updates else 'false'}\n")


def main() -> int:
    parser = argparse.ArgumentParser(description="Sync Homebrew Formulas from GitHub Releases")
    parser.add_argument("--dry-run", action="store_true", help="Check releases without writing files")
    parser.add_argument(
        "--no-download-fallback",
        action="store_true",
        help="Fail instead of downloading archives when SHA256SUMS/API digest is missing",
    )
    args = parser.parse_args()

    updates: List[str] = []
    for target in TARGETS:
        formula_name = target["formula"]
        repo = target["repo"]
        kind = target["kind"]
        formula_path = FORMULAS_DIR / f"{formula_name}.rb"
        if not formula_path.exists():
            print(f"[error] missing formula file: {formula_path}", file=sys.stderr)
            return 1

        try:
            release = fetch_latest_release(repo)
        except urllib.error.URLError as exc:
            print(f"[error] failed to fetch latest release for {repo}: {exc}", file=sys.stderr)
            return 1

        tag = release["tag_name"]
        version = tag[1:]

        assets = release.get("assets") or []
        asset_by_name = {a.get("name"): a for a in assets if a.get("name")}

        checksums: Dict[str, str] = {}
        checksums_name = target.get("checksums_asset")
        if checksums_name and checksums_name in asset_by_name:
            cs_url = asset_by_name[checksums_name].get("browser_download_url")
            if cs_url:
                try:
                    checksums = parse_checksums(fetch_text(cs_url))
                except urllib.error.URLError as exc:
                    print(
                        f"[warn] failed to fetch {checksums_name} for {repo}: {exc}; falling back to asset digest",
                        file=sys.stderr,
                    )

        if kind == "npm-tarball":
            expected_name = target["asset_template"].format(version=version)
            asset: Optional[Dict] = asset_by_name.get(expected_name)
            if not asset:
                print(
                    f"[warn] {repo} {tag} missing expected asset {expected_name}; skipping update",
                    file=sys.stderr,
                )
                continue
            sha256 = extract_sha256(
                asset, checksums=checksums, allow_download=not args.no_download_fallback
            )
            download_url = f"https://github.com/{repo}/releases/download/{tag}/{expected_name}"
            changed, old_ver = update_npm_tarball_formula(
                formula_path, download_url, sha256, dry_run=args.dry_run,
                lock=npm_lock(repo, tag) if target.get("npm_lock") else None,
            )
        else:
            platform_updates: Dict[str, Tuple[str, str]] = {}
            missing_asset = False
            for plat in target["platforms"]:
                expected_name = plat["asset_template"].format(version=version)
                asset = asset_by_name.get(expected_name)
                if not asset:
                    print(
                        f"[warn] {repo} {tag} missing expected asset {expected_name}; skipping update",
                        file=sys.stderr,
                    )
                    missing_asset = True
                    break
                sha256 = extract_sha256(
                    asset, checksums=checksums, allow_download=not args.no_download_fallback
                )
                download_url = f"https://github.com/{repo}/releases/download/{tag}/{expected_name}"
                platform_updates[plat["key"]] = (download_url, sha256)

            if missing_asset:
                continue

            changed, old_ver = update_multi_platform_formula(
                formula_path, version, platform_updates, dry_run=args.dry_run
            )

        if changed:
            prefix = "[dry-run] would update" if args.dry_run else "[updated]"
            print(f"{prefix} formula/{formula_name}: {old_ver} -> {version}")
            updates.append(f"{formula_name} {version}")
        else:
            print(f"[ok] formula/{formula_name} is already up to date ({version})")

    write_github_output(updates)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
