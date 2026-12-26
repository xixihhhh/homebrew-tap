# Homebrew Tap for xixihhhh Studio (`xixihhhh/homebrew-tap`)

Official Homebrew Tap (Formulas & Casks) for open-source, local-first AI developer tools and desktop apps by [xixihhhh](https://github.com/xixihhhh) ([Studio Hub](https://xixihhhh.github.io/)).

[xixihhhh 开源工具矩阵](https://xixihhhh.github.io/zh.html)的官方 Homebrew 仓库，包含 macOS / Linux CLI Formula 与 macOS 桌面应用 Cask。

---

## Available Formulas (CLI — macOS & Linux) / 命令行工具

| Formula | Project | Description | Platforms | Version | License |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `muxgate` | **[MuxGate](https://github.com/xixihhhh/muxgate)** | Single-binary async multimodal media gateway for AI video, image & audio models / 开源多模态 AI 媒体网关 | macOS (arm64/x64) · Linux (arm64/x64) | `0.2.0` | MIT |

## Available Casks (macOS Apple Silicon Desktop Apps) / 桌面应用

| Cask | Application | Description | Version | License |
| :--- | :--- | :--- | :--- | :--- |
| `clipforge` | **[ClipForge](https://github.com/xixihhhh/clipforge)** | Local-first AI e-commerce & UGC short-video factory / 本地 AI 带货短视频工厂 | `0.13.2` | AGPL-3.0 |
| `hotclip` | **[HotClip](https://github.com/xixihhhh/hotclip)** | Local-first open-source AI highlight clipper / 本地开源 AI 直播切片工具 | `0.39.0` | AGPL-3.0 |

> Looking for **[Dramake](https://github.com/xixihhhh/ai-short-drama-skill)** (AI short-drama director skill)? Install it via `npx skills add xixihhhh/ai-short-drama-skill --skill dramake-en` (or `--skill dramake` for Chinese).
> Windows users can install MuxGate, ClipForge, and HotClip via **[xixihhhh/scoop-bucket](https://github.com/xixihhhh/scoop-bucket)**.

---

## Quick Install / 快速安装

### One-line install / 一行安装

```bash
# CLI Formula (macOS arm64/intel & Linux arm64/x64)
brew install xixihhhh/tap/muxgate

# macOS Desktop Casks (Apple Silicon)
brew install --cask xixihhhh/tap/clipforge
brew install --cask xixihhhh/tap/hotclip
```

### Or tap first / 或先订阅 Tap

```bash
brew tap xixihhhh/tap
brew install muxgate
brew install --cask clipforge hotclip
```

### Upgrade / 升级

```bash
brew upgrade muxgate
brew upgrade --cask clipforge hotclip
```

### Uninstall / 卸载

```bash
brew uninstall muxgate

# Keep local project data / 保留本地项目数据
brew uninstall --cask clipforge hotclip

# Remove app and local Application Support data / 彻底清理应用与本地数据
brew uninstall --cask --zap clipforge hotclip
```

---

## First Launch on macOS (Gatekeeper) / 首次打开提示

The desktop casks (`ClipForge` & `HotClip`) are currently distributed without Apple Developer ID notarization. If macOS displays *"cannot be opened because the developer cannot be verified"* or *"is damaged"*, run:

两款桌面应用目前尚未接入 Apple Developer ID 公证。如果 macOS 首次启动拦截，请右键应用选择「打开」，或在终端执行：

```bash
xattr -cr /Applications/ClipForge.app
xattr -cr /Applications/HotClip.app
```

---

## Automatic Release Sync / 自动版本同步

This tap runs [`.github/workflows/sync-releases.yml`](./.github/workflows/sync-releases.yml) daily (and via manual dispatch) using [`scripts/sync_casks.py`](./scripts/sync_casks.py) and [`scripts/sync_formulas.py`](./scripts/sync_formulas.py) to read the latest GitHub Release versions and official SHA256 digests from `xixihhhh/muxgate`, `xixihhhh/clipforge`, and `xixihhhh/hotclip`, validate Ruby syntax, and commit updates automatically.

## License

Tap definitions and sync scripts in this repository are licensed under the [MIT License](./LICENSE). Each installed application remains governed by its own upstream license (MIT for MuxGate; AGPL-3.0 for ClipForge and HotClip).
