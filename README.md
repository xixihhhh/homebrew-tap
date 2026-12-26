# Homebrew Tap for xixihhhh Studio (`xixihhhh/homebrew-tap`)

Official Homebrew Tap (Formulas & Casks) for open-source, local-first AI developer tools and desktop apps by [xixihhhh](https://github.com/xixihhhh) ([Studio Hub](https://xixihhhh.github.io/)).

[xixihhhh 开源工具矩阵](https://xixihhhh.github.io/zh.html)的官方 Homebrew 仓库，包含 macOS / Linux CLI Formula 与 macOS 桌面应用 Cask。

---

## Available Formulas (CLI — macOS & Linux) / 命令行与本地工作室

| Formula | Project | Description | Runtime / Platforms | Version | License |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `nodereel` | **[NodeReel](https://github.com/xixihhhh/nodereel)** | Local-first multimodal node workflow OS (42+ nodes, SQLite + SHA-256 CAS cache, local FFmpeg, CSV batch matrix & 10-tool MCP) / 本地优先多模态节点工作流操作系统 | Node.js · macOS & Linux | `0.1.0` | MIT |
| `screenforge` | **[ScreenForge](https://github.com/xixihhhh/screenforge)** | Open-source cross-platform Screen Studio (120Hz spring auto-zoom 5-track NLE, 1-click silence cut, FCPXML v1.10, 4K 60fps FFmpeg & 8-tool MCP) / 跨平台开源 Screen Studio | Node.js · macOS & Linux | `0.1.0` | MIT |
| `muxgate` | **[MuxGate](https://github.com/xixihhhh/muxgate)** | Single-binary async multimodal media gateway with OpenAI `/v1/images/generations` proxy, SHA-256 cache, vault & budget guard / 开源多模态 AI 媒体网关 | Pure Go · macOS & Linux (arm64/x64) | `0.3.0` | MIT |
| `mcptape` | **[MCPTape](https://github.com/xixihhhh/mcptape)** | Token-Diet proxy, Auto-Patch Config Doctor, offline HTML audit reports, policy firewall & DevTools for MCP / MCP 流量示波器、配置体检与参数防火墙 | Node.js · macOS & Linux | `0.3.0` | MIT |
| `uiproof` | **[UIProof](https://github.com/xixihhhh/uiproof)** | Visual verification CLI & MCP server with dual-theme light/dark CDP proof, 4-viewport responsive matrix & WCAG contrast audit / AI 编程 Agent 视觉验收引擎 | Node.js · macOS & Linux | `0.3.0` | MIT |
| `cutbridge` | **[CutBridge](https://github.com/xixihhhh/cutbridge)** | Universal NLE timeline converter, exact rational frame-rate conform engine, ripple editor & MCP server / 跨剪辑软件时间线互转与帧率整形工具 | Node.js · macOS & Linux | `0.3.0` | MIT |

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
# Heavyweight Local Studios (macOS & Linux)
brew install xixihhhh/tap/nodereel
brew install xixihhhh/tap/screenforge

# DevTools CLI Formulas (macOS & Linux)
brew install xixihhhh/tap/muxgate
brew install xixihhhh/tap/mcptape
brew install xixihhhh/tap/uiproof
brew install xixihhhh/tap/cutbridge

# Install all 6 Formulas in one line
brew install xixihhhh/tap/nodereel screenforge mcptape muxgate uiproof cutbridge

# macOS Desktop Casks (Apple Silicon)
brew install --cask xixihhhh/tap/clipforge
brew install --cask xixihhhh/tap/hotclip
```

### Or tap first / 或先订阅 Tap

```bash
brew tap xixihhhh/tap
brew install nodereel screenforge muxgate mcptape uiproof cutbridge
brew install --cask clipforge hotclip
```

### Upgrade / 升级

```bash
brew upgrade nodereel screenforge muxgate mcptape uiproof cutbridge
brew upgrade --cask clipforge hotclip
```

### Uninstall / 卸载

```bash
brew uninstall nodereel screenforge muxgate mcptape uiproof cutbridge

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

This tap runs [`.github/workflows/sync-releases.yml`](./.github/workflows/sync-releases.yml) daily (and via manual dispatch) using [`scripts/sync_casks.py`](./scripts/sync_casks.py) and [`scripts/sync_formulas.py`](./scripts/sync_formulas.py) to read the latest GitHub Release versions and official SHA256 digests from `xixihhhh/nodereel`, `xixihhhh/screenforge`, `xixihhhh/muxgate`, `xixihhhh/mcptape`, `xixihhhh/uiproof`, `xixihhhh/cutbridge`, `xixihhhh/clipforge`, and `xixihhhh/hotclip`, validate Ruby syntax, and commit updates automatically.

## License

Tap definitions and sync scripts in this repository are licensed under the [MIT License](./LICENSE). Each installed application remains governed by its own upstream license (MIT for NodeReel, ScreenForge, MuxGate, MCPTape, UIProof, and CutBridge; AGPL-3.0 for ClipForge and HotClip).
