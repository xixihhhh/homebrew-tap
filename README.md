# Homebrew Tap for Open AI Video Suite (`xixihhhh/homebrew-tap`)

Official Homebrew Cask tap for macOS (Apple Silicon / `arm64`) desktop apps in the [Open AI Video Suite](https://xixihhhh.github.io/) by [xixihhhh](https://github.com/xixihhhh).

[Open AI Video Suite](https://xixihhhh.github.io/zh.html)（开源本地优先 AI 视频工具套件）的官方 macOS Homebrew Cask 仓库。

---

## Available Casks / 包含应用

| Cask | Application | Description | Version | License |
| :--- | :--- | :--- | :--- | :--- |
| `clipforge` | **[ClipForge](https://github.com/xixihhhh/clipforge)** | Local-first AI e-commerce & UGC short-video factory / 本地 AI 带货短视频工厂 | `0.13.1` | AGPL-3.0 |
| `hotclip` | **[HotClip](https://github.com/xixihhhh/hotclip)** | Local-first open-source AI highlight clipper / 本地开源 AI 直播切片工具 | `0.38.1` | AGPL-3.0 |

> Looking for **[Dramake](https://github.com/xixihhhh/ai-short-drama-skill)** (AI short-drama director skill)? Install it via `npx skills add xixihhhh/ai-short-drama-skill --skill dramake-en` (or `--skill dramake` for Chinese).
> Windows users can install ClipForge and HotClip via **[xixihhhh/scoop-bucket](https://github.com/xixihhhh/scoop-bucket)**.

---

## Quick Install / 快速安装

### One-line install / 一行安装

```bash
brew install --cask xixihhhh/tap/clipforge
brew install --cask xixihhhh/tap/hotclip
```

### Or tap first / 或先订阅 Tap

```bash
brew tap xixihhhh/tap
brew install --cask clipforge
brew install --cask hotclip
```

### Upgrade / 升级

```bash
brew upgrade --cask clipforge hotclip
```

### Uninstall / 卸载

```bash
# Keep local project data / 保留本地项目数据
brew uninstall --cask clipforge
brew uninstall --cask hotclip

# Remove app and local Application Support data / 彻底清理应用与本地数据
brew uninstall --cask --zap clipforge
brew uninstall --cask --zap hotclip
```

---

## First Launch on macOS (Gatekeeper) / 首次打开提示

Both apps are currently distributed without Apple Developer ID notarization. If macOS displays *"cannot be opened because the developer cannot be verified"* or *"is damaged"*, run:

两款桌面应用目前尚未接入 Apple Developer ID 公证。如果 macOS 首次启动拦截，请右键应用选择「打开」，或在终端执行：

```bash
xattr -cr /Applications/ClipForge.app
xattr -cr /Applications/HotClip.app
```

---

## Automatic Release Sync / 自动版本同步

This tap runs [`.github/workflows/sync-releases.yml`](./.github/workflows/sync-releases.yml) daily (and via manual dispatch) using [`scripts/sync_casks.py`](./scripts/sync_casks.py) to read the latest GitHub Release versions and official SHA256 digests from `xixihhhh/clipforge` and `xixihhhh/hotclip`, validate Ruby syntax, and commit updates automatically.

## License

Tap definitions and sync scripts in this repository are licensed under the [MIT License](./LICENSE). Each installed application remains governed by its own upstream license (AGPL-3.0).
