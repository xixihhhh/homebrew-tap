# xixihhhh Studio · Homebrew tap

[Studio](https://xixihhhh.github.io/) · [中文目录](https://xixihhhh.github.io/zh.html) · [Windows packages](https://github.com/xixihhhh/scoop-bucket)

Use the [fully qualified tap name](https://docs.brew.sh/Taps) to install an individual tool.

## Check a timeline · 核对时间线

[Inspect a timeline in the browser](https://xixihhhh.github.io/cutbridge/inspector.html), [compare 13 public ASWF OTIO samples](https://xixihhhh.github.io/cutbridge/otio-benchmark.html) or [inspect the separate 88-case compatibility matrix](https://xixihhhh.github.io/cutbridge/conformance-matrix.html). Run the local checks in an empty directory.

```sh
brew install xixihhhh/tap/cutbridge
cutbridge conformance run --json
cutbridge convert --example hotclip --to fcpxml -o handoff.fcpxml
cutbridge inspect --example hotclip --to manifest --check-media --fail-on-red --json
```

The matrix counts failures separately from tool errors. Add `--strict` to exit 1 on measured failures. Commercial editors were not tested. Expect two clips and two titles in `handoff.fcpxml`. The last command deliberately exits 1. The example references a recording that is absent. Use the media check on trusted timelines.

兼容矩阵统计各转换工具的回读结果，未在商业剪辑软件中验证。加上 `--strict` 可让测出失败的检查返回 1。样例自带剪辑数据，未附原片。转换结果包含两段画面和两条字幕，最后一条命令会报缺片并返回 1。只对可信工程检查本机媒体。

<details>
<summary>More examples · 权限验证和多语配音</summary>

Try a local agent task in an empty directory.

```sh
brew install xixihhhh/tap/taskproof
taskproof demo
```

TaskProof compares the requested viewer role with the stored permission. For a multilingual editing sample, inspect `lesson/plan.json` before confirming any replacement recordings.

```sh
brew install xixihhhh/tap/revcut
revcut demo --out lesson
```

</details>

## Twelve formulas for macOS and Linux · 十二个命令行工具

| Formula | Release | First use |
| --- | --- | --- |
| [cutstudio](Formula/cutstudio.rb) | [1.1.0](https://github.com/xixihhhh/cutstudio/releases/tag/v1.1.0) | Launch the WebGPU WGSL + WebCodecs dual-track `avc1` + `mp4a` AAC sound-on 4K browser NLE, OPFS vault & RFC-6455 Live AI MCP Bridge (`cutstudio studio`, 14/14 annotated MCP tools) · WebGPU 4K 浏览器非编、双轨声画硬件 MP4 直出、OPFS 工程库与实时 AI MCP 桥接 |
| [dubforge](Formula/dubforge.rb) | [0.2.0](https://github.com/xixihhhh/dubforge/releases/tag/v0.2.0) | Local video translation, loopback `dubforge studio` visual workstation, zero-shot voice-cloning refs, M&E-preserving dubbing & pluggable MuseTalk/LatentSync/RunPod lip-sync (`dubforge studio`, 10/10 annotated MCP tools) · 本地视频翻译、`dubforge studio` 本地可视化工作站、声纹克隆参考提取、保留 M&E 混音与口型同步配音 |
| [orbitreel](Formula/orbitreel.rb) | [0.2.0](https://github.com/xixihhhh/orbitreel/releases/tag/v0.2.0) | Zero-Blender 3D product launch & Audio Beat-Sync keyframe camera choreography studio (`orbitreel studio`, 5 device rigs, 8 launch presets, 48kHz stereo soundtrack MP4 & Alpha WebM, 11/11 annotated MCP tools) · 零 Blender 3D 产品发布、音频卡点运镜与本地 `orbitreel studio` 工作台（11/11 全标注 MCP） |
| [beatdeck](Formula/beatdeck.rb) | [0.2.1](https://github.com/xixihhhh/beatdeck/releases/tag/v0.2.1) | Import SRT/VTT/HotClip captions, chain multi-scene beats with 6 spring transitions across 12 templates, export 4K60/ProRes 4444/Alpha WebM (`beatdeck templates`, 10/10 annotated MCP tools) · 字幕导入卡点、多场景 6 转场、12 套商业模板与 4K60/ProRes 4444 导出 |
| [taskproof](Formula/taskproof.rb) | [0.3.1](https://github.com/xixihhhh/taskproof/releases/tag/v0.3.1) | Embed a challenge and inspect the saved result (5/5 annotated MCP tools) · 嵌入实训卡片，核对保存结果 |
| [revcut](Formula/revcut.rb) | [0.5.0](https://github.com/xixihhhh/revcut/releases/tag/v0.5.0) | Fit multilingual dub durations (`revcut fit`), compile `CutBridge Timeline Patch v1` (`revcut patch`) and mix M&E (5/5 annotated MCP tools) · 多语配音时长拟合、CutBridge 时间线补丁导出与闪避混音 |
| [nodereel](Formula/nodereel.rb) | [0.7.1](https://github.com/xixihhhh/nodereel/releases/tag/v0.7.1) | Export DAG C2PA provenance bundles (`nodereel provenance`), sweep 2027-01 models (LTX-2.5, HappyWan, Seedance 2.6, MAGI-2.5) and preflight ComfyUI presets (13/13 annotated MCP tools) · DAG 级联 C2PA 血统导出、2027-01 模型扫参（含 LTX-2.5）与 ComfyUI 预检 |
| [screenforge](Formula/screenforge.rb) | [0.6.0](https://github.com/xixihhhh/screenforge/releases/tag/v0.6.0) | Add Smart Click Spotlight vignettes, studio bezels, velocity 3D tilt, keystroke HUD and CutStudio V2 overlay export (`screenforge present`, 10/10 annotated MCP tools) · 点击聚光灯暗角、工作室边框、3D 倾斜、快捷键 HUD 与 CutStudio 叠加包导出 |
| [cutbridge](Formula/cutbridge.rb) | [0.9.1](https://github.com/xixihhhh/cutbridge/releases/tag/v0.9.1) | Apply reversible `Timeline Patch v1` edits (`cutbridge patch`), verify C2PA provenance (`cutbridge verify-provenance`) and convert/repair timelines (16/16 annotated MCP tools) · 非破坏性时间线补丁、C2PA 血统验真与多格式互转修补 |
| [muxgate](Formula/muxgate.rb) | [0.7.3](https://github.com/xixihhhh/muxgate/releases/tag/v0.7.3) | Inspect the 47-model 2027-01 catalog with `license_tier` filtering (incl. LTX-2.5 & HappyWan), estimate costs and simulate jobs (10/10 annotated MCP tools) · 47 模型目录与商用许可分层（含 LTX-2.5）、估价与本地模拟账本 |
| [mcptape](Formula/mcptape.rb) | [0.7.0](https://github.com/xixihhhh/mcptape/releases/tag/v0.7.0) | Enforce 12 security rules incl. Tool Poisoning & runtime Rug-Pull schema lock (`mcptape guard`), scaffold 5 presets (`mcptape guard-init`), render PR comments (`mcptape pr-comment`) and audit skills offline · 12 规则安全防火墙（防投毒与 Rug-Pull 锁）、5 套策略预设、PR 评论渲染与 25 条实测公开榜 |
| [uiproof](Formula/uiproof.rb) | [0.4.1](https://github.com/xixihhhh/uiproof/releases/tag/v0.4.1) | Compare themes and check layout shifts (8/8 annotated MCP tools) · 对照明暗主题与布局偏移 |

The Ruby definitions carry the current package versions and SHA-256 values. MuxGate uses native arm64 or x86_64 binaries. The other eleven commands use Node.js. DubForge, OrbitReel, BeatDeck, RevCut, CutBridge, ScreenForge and NodeReel also install FFmpeg for local media work. CutBridge uses FFmpeg and ffprobe to check audio in an exported file with `verify-sync`. UIProof needs an available Chromium-based browser for capture.

选择所需工具即可。一次安装全部命令行工具时，每一项都使用完整名称。网页模拟和接入真实模型的费用不同，使用付费服务前请核对项目配置。

```sh
brew install xixihhhh/tap/cutstudio xixihhhh/tap/dubforge xixihhhh/tap/orbitreel xixihhhh/tap/beatdeck xixihhhh/tap/taskproof xixihhhh/tap/revcut xixihhhh/tap/nodereel xixihhhh/tap/screenforge xixihhhh/tap/cutbridge xixihhhh/tap/muxgate xixihhhh/tap/mcptape xixihhhh/tap/uiproof
```

## Desktop apps · 仅限 Apple Silicon Mac

| Cask | Release | Package |
| --- | --- | --- |
| [clipforge](Casks/clipforge.rb) | [0.20.2](https://github.com/xixihhhh/clipforge/releases/tag/v0.20.2) | ClipForge-0.20.2-arm64.dmg |
| [hotclip](Casks/hotclip.rb) | [0.44.0](https://github.com/xixihhhh/hotclip/releases/tag/v0.44.0) | HotClip-0.44.0-mac-arm64.dmg |

```sh
brew install --cask xixihhhh/tap/clipforge xixihhhh/tap/hotclip
```

Apple Developer ID notarization has not been verified for these builds. A matching digest shows that the downloaded bytes match the pinned file. It cannot authenticate the developer or establish that the app is safe. If Gatekeeper blocks launch, stop and review [Apple’s guidance](https://support.apple.com/en-us/102445).

这两款桌面包尚未核实 Apple 开发者公证。手动下载时，在文件所在目录计算 SHA-256，逐字对照上表对应的 Cask 和发布页。摘要不符请停止安装。系统警告需要单独核查，勿批量移除隔离标记。

```sh
shasum -a 256 ClipForge-0.20.2-arm64.dmg
shasum -a 256 HotClip-0.44.0-mac-arm64.dmg
```

## Maintenance · 维护

```sh
brew update
brew upgrade xixihhhh/tap/taskproof
brew uninstall xixihhhh/tap/taskproof
brew uninstall --cask xixihhhh/tap/hotclip
```

Run only the command you need. The examples remove the package without requesting a purge of local projects.

The [release workflow](.github/workflows/sync-releases.yml) tracks [formulas](scripts/sync_formulas.py) and [casks](scripts/sync_casks.py). The [verification workflow](.github/workflows/ci.yml) checks Ruby syntax and compares all published download URLs and hashes against their tagged release assets. TaskProof installs its runtime dependencies from the SHA-256-pinned [lockfile for v0.3.1](https://github.com/xixihhhh/taskproof/blob/v0.3.1/package-lock.json). Homebrew passes its standard local npm flags, including the minimum release age for version selection and disabled install scripts. npm ci uses the exact versions and integrity hashes already recorded in the lockfile. The age filter does not reselect those pinned versions. The smoke test runs the invitation example in a temporary directory.

TaskProof 使用同一发行标签下的依赖锁文件，校验文件摘要并按锁定版本安装，保留 Homebrew 的依赖选择参数。安装时不会从版本范围重新挑选依赖。在仓库根目录执行以下脚本。

```sh
python3 scripts/sync_formulas.py --dry-run --no-download-fallback
python3 scripts/sync_casks.py --dry-run --no-download-fallback
python3 scripts/check_releases.py
bash scripts/test_taskproof.sh
```

Run `brew style` inside the installed tap so Homebrew applies its Formula and Cask rules. Check that the tap’s commit matches the revision under review.

在已安装的 Tap 目录里执行样式检查，先核对提交号。普通目录可能套用通用 Ruby 规则。

```sh
cd "$(brew --repository xixihhhh/tap)" && git rev-parse HEAD
brew style Formula/*.rb Casks/*.rb
```

[MIT](LICENSE) covers the tap definitions and scripts. The command-line projects use MIT. ClipForge and HotClip use AGPL-3.0-only.
