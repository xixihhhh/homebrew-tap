# xixihhhh Studio · Homebrew tap

[Studio](https://xixihhhh.github.io/) · [中文目录](https://xixihhhh.github.io/zh.html) · [Windows packages](https://github.com/xixihhhh/scoop-bucket)

Install an individual command with its [fully qualified tap name](https://docs.brew.sh/Taps). Try a local agent task in an empty directory.

```sh
brew install xixihhhh/tap/taskproof
taskproof demo
```

TaskProof compares the requested viewer role with the stored permission. For a multilingual editing sample, run the following and inspect `lesson/plan.json` before confirming any replacement recordings.

```sh
brew install xixihhhh/tap/revcut
revcut demo --out lesson
```

## Eight formulas for macOS and Linux · 八个命令行工具

| Formula | Release | First use |
| --- | --- | --- |
| [taskproof](Formula/taskproof.rb) | [0.1.0](https://github.com/xixihhhh/taskproof/releases/tag/v0.1.0) | Verify a saved state and its evidence · 验证任务结果 |
| [revcut](Formula/revcut.rb) | [0.1.0](https://github.com/xixihhhh/revcut/releases/tag/v0.1.0) | Review subtitles and dubbing after a recut · 多语改版复核 |
| [nodereel](Formula/nodereel.rb) | [0.2.0](https://github.com/xixihhhh/nodereel/releases/tag/v0.2.0) | Validate a local media graph · 校验节点工作流 |
| [screenforge](Formula/screenforge.rb) | [0.2.0](https://github.com/xixihhhh/screenforge/releases/tag/v0.2.0) | Export a recording or editing timeline · 录屏与工程导出 |
| [cutbridge](Formula/cutbridge.rb) | [0.4.0](https://github.com/xixihhhh/cutbridge/releases/tag/v0.4.0) | Convert timelines and flag lost effects · 时间线转换与保真检查 |
| [muxgate](Formula/muxgate.rb) | [0.4.0](https://github.com/xixihhhh/muxgate/releases/tag/v0.4.0) | Inspect a simulated media job · 模拟媒体任务 |
| [mcptape](Formula/mcptape.rb) | [0.3.0](https://github.com/xixihhhh/mcptape/releases/tag/v0.3.0) | Audit an MCP configuration · 检查 MCP 配置 |
| [uiproof](Formula/uiproof.rb) | [0.3.0](https://github.com/xixihhhh/uiproof/releases/tag/v0.3.0) | Compare browser states · 对照浏览器页面 |

The Ruby definitions carry the current package versions and SHA-256 values. MuxGate uses native arm64 or x86_64 binaries. The other seven commands use Node.js. RevCut, ScreenForge and NodeReel also install FFmpeg for local media work. UIProof needs an available Chromium-based browser for capture.

选择所需工具即可。一次安装全部命令行工具时，每一项都使用完整名称。网页模拟和接入真实模型的费用不同，使用付费服务前请核对项目配置。

```sh
brew install xixihhhh/tap/taskproof xixihhhh/tap/revcut xixihhhh/tap/nodereel xixihhhh/tap/screenforge xixihhhh/tap/cutbridge xixihhhh/tap/muxgate xixihhhh/tap/mcptape xixihhhh/tap/uiproof
```

## Desktop apps · 仅限 Apple Silicon Mac

| Cask | Release | Package |
| --- | --- | --- |
| [clipforge](Casks/clipforge.rb) | [0.13.3](https://github.com/xixihhhh/clipforge/releases/tag/v0.13.3) | ClipForge-0.13.3-arm64.dmg |
| [hotclip](Casks/hotclip.rb) | [0.39.1](https://github.com/xixihhhh/hotclip/releases/tag/v0.39.1) | HotClip-0.39.1-mac-arm64.dmg |

```sh
brew install --cask xixihhhh/tap/clipforge xixihhhh/tap/hotclip
```

These builds do not provide Apple Developer ID notarization. [ClipForge](https://github.com/xixihhhh/clipforge/blob/v0.13.3/.github/workflows/release.yml) describes its build as unsigned. [HotClip](https://github.com/xixihhhh/hotclip/blob/v0.39.1/README.md) uses ad hoc signing. A matching digest shows that the downloaded bytes match the pinned file. It cannot authenticate the developer or establish that the app is safe. If Gatekeeper blocks launch, stop and review [Apple’s guidance](https://support.apple.com/en-us/102445).

这两款桌面包均未提供 Apple 开发者公证。手动下载时，在文件所在目录计算 SHA-256，逐字对照上表对应的 Cask 和发布页。摘要不符请停止安装。系统警告需要单独核查，勿批量移除隔离标记。

```sh
shasum -a 256 ClipForge-0.13.3-arm64.dmg
shasum -a 256 HotClip-0.39.1-mac-arm64.dmg
```

## Maintenance · 维护

```sh
brew update
brew upgrade xixihhhh/tap/taskproof
brew uninstall xixihhhh/tap/taskproof
brew uninstall --cask xixihhhh/tap/hotclip
```

Run only the command you need. The examples remove the package without requesting a purge of local projects.

The [release workflow](.github/workflows/sync-releases.yml) tracks [formulas](scripts/sync_formulas.py) and [casks](scripts/sync_casks.py). The [verification workflow](.github/workflows/ci.yml) checks Ruby syntax and compares all published download URLs and hashes against their tagged release assets. TaskProof installs its runtime dependencies from the SHA-256-pinned [lockfile for v0.1.0](https://github.com/xixihhhh/taskproof/blob/v0.1.0/package-lock.json). Homebrew passes its standard local npm flags, including the minimum release age for version selection and disabled install scripts. npm ci uses the exact versions and integrity hashes already recorded in the lockfile. The age filter does not reselect those pinned versions. The smoke test runs the invitation example in a temporary directory.

TaskProof 使用同一发行标签下的依赖锁文件，校验文件摘要并按锁定版本安装，保留 Homebrew 的依赖选择参数。安装时不会从版本范围重新挑选依赖。可在仓库根目录执行以下检查。

```sh
python3 scripts/sync_formulas.py --dry-run --no-download-fallback
python3 scripts/sync_casks.py --dry-run --no-download-fallback
python3 scripts/check_releases.py
bash scripts/test_taskproof.sh
brew style Formula/*.rb Casks/*.rb
```

[MIT](LICENSE) covers the tap definitions and scripts. The command-line projects use MIT. ClipForge and HotClip use AGPL-3.0-only.
