# TimeTracker

<p align="center">
  <img src="Resources/AppIconReference.png" width="120" height="120" alt="TimeTracker Icon" />
</p>

<p align="center">
  <strong>一款轻量、无感、原生构建的 macOS 菜单栏时间追踪与专注伴侣</strong>
</p>

<p align="center">
  <a href="https://github.com/0xr1ngs/TimeTracker/releases"><img src="https://img.shields.io/github/v/release/0xr1ngs/TimeTracker?style=flat-square" alt="Latest Release" /></a>
  <a href="https://github.com/0xr1ngs/TimeTracker/actions/workflows/release.yml"><img src="https://img.shields.io/github/actions/workflow/status/0xr1ngs/TimeTracker/release.yml?style=flat-square&label=Release%20Build" alt="Release Build" /></a>
  <img src="https://img.shields.io/badge/platform-macOS%2013.0%2B-blue?style=flat-square" alt="macOS 13.0+" />
  <img src="https://img.shields.io/badge/SwiftUI-Native-orange?style=flat-square" alt="SwiftUI Native" />
</p>

<p align="center">
  简体中文 | <a href="README_EN.md">English</a>
</p>

---

**TimeTracker** 使用 SwiftUI 与 AppKit 原生打造，安静地常驻于 macOS 菜单栏（不占用 Dock 栏）。它能够根据锁屏/解锁与闲置状态自动区分工作与休息，配合分级久坐提醒、可拖拽旋钮番茄钟与 7 天趋势统计，帮你建立健康可持续的工作节奏。

## 界面预览

<table>
  <tr>
    <td align="center" width="50%">
      <img src="Screenshots/dashboard-light.png" alt="今日概览（浅色）" /><br />
      <sub>今日概览（浅色模式）</sub>
    </td>
    <td align="center" width="50%">
      <img src="Screenshots/dashboard-dark-compact.png" alt="今日概览（深色）" /><br />
      <sub>今日概览（深色紧凑模式）</sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="50%">
      <img src="Screenshots/focus-light.png" alt="专注番茄钟" /><br />
      <sub>可拖拽旋钮专注计时</sub>
    </td>
    <td align="center" width="50%">
      <img src="Screenshots/reminder-light.png" alt="醒目休息提醒卡片" /><br />
      <sub>60 分钟分级醒目休息提醒卡片</sub>
    </td>
  </tr>
</table>

## 核心功能

- **菜单栏极简常驻**：仅在菜单栏显示当前连续时长，支持简短（`2h 15m`）、数字（`02:15`）、分钟（`135m`）三种格式，点击即可打开控制中心。
- **无感自动追踪**：
  - 监听系统锁屏 / 解锁事件：锁屏自动切换为休息，解锁自动恢复工作。
  - **自动闲置判定**：可自定义无操作时长（1–60 分钟），超时自动记为休息并发送提醒。
  - **午休免记录**：可自由设置午休时段（10:00–16:00，30 分钟步进），时段内暂停计时与提醒，不污染日常数据。
  - 凌晨 4:00 自动跨日重置，贴合夜猫子作息。
- **分级休息提醒**：
  - 连续工作 **30 分钟**：发送静默系统小窗通知，不打断心流。
  - 连续工作 **60 分钟**：弹出居中浮层休息卡片并配一次轻提示音，支持一键「开始休息」或「10 分钟后提醒」。
  - 超过 1 小时后每 **15 分钟**重复提醒；休息、锁屏或进入午休后自动重置周期；设置页可随时预览卡片与测试系统通知图标。
- **今日概览与三环进度**：
  - 展示本次连续工作时长、下次提醒倒计时，以及工作 / 休息 / 专注三项目标进度环。
  - 自动统计上午（12:00 前）与下午（12:00 后）的工作/休息时间分布。
- **旋钮专注番茄钟**：
  - 支持鼠标/触控板直接拖动圆环调整 5–60 分钟时长，或一键选用 `15 / 25 / 45 / 60 min` 预设。
  - 可通过 macOS 快捷指令自动联动系统「专注模式 / 勿扰模式」。
- **周度统计与数据导出**：
  - 基于 Swift Charts 展示过去 7 天工作与休息柱状图（自动区分工作日与周末）及目标达标天数。
  - 所有历史数据仅保存在本地（`~/Library/Application Support/com.antigravity.TimeTracker/records.json`），支持一键导出 CSV。
- **双语与系统集成**：支持简体中文 / English 实时切换，基于 `SMAppService` 支持原生开机自动启动。

## 下载与安装

1. 前往 [GitHub Releases](https://github.com/0xr1ngs/TimeTracker/releases) 下载最新版本的 **Universal（Apple Silicon + Intel 通用）** `.dmg` 或 `.zip` 安装包。
2. 打开 `.dmg`，将 `TimeTracker.app` 拖入 `Applications`（应用程序）文件夹即可。

> **系统要求**：macOS 13.0 (Ventura) 及以上版本。
>
> **首次打开提示**：由于开源发行版使用 Ad-hoc 本地签名（未经 Apple 开发者公证），首次运行时若 macOS 提示“无法验证开发者”或“已损坏”，请打开终端执行以下命令后重新启动：
> ```bash
> xattr -cr /Applications/TimeTracker.app
> ```
> 或在「系统设置 → 隐私与安全性」底部点击「仍要打开」。

## 联动系统勿扰模式（可选）

如果希望在开启/结束专注时自动开关 macOS 勿扰模式，只需在系统「快捷指令（Shortcuts）」App 中创建两个指令：

1. 新建快捷指令，命名为 `FocusOn`，添加操作「设定专注模式」→ **开启** 勿扰模式。
2. 新建快捷指令，命名为 `FocusOff`，添加操作「设定专注模式」→ **关闭** 勿扰模式。
3. 在 TimeTracker 的「设置 → 联动系统专注模式」中打开开关即可。

## 从源码构建

需要安装完整版 Xcode（macOS 13+ SDK）与 Python 3：

```bash
# 克隆仓库
git clone https://github.com/0xr1ngs/TimeTracker.git
cd TimeTracker

# 编译当前架构的 .app 包
./build.sh

# 或编译 Universal（arm64 + x86_64）通用二进制
BUILD_UNIVERSAL=1 ./build.sh

# 校验打包后的图标、签名与最低系统版本
python3 Tests/check_bundle.py TimeTracker.app

# 运行单元测试与界面检查
./Tests/run_checks.sh
```

也可以通过 [XcodeGen](https://github.com/yonaskolb/XcodeGen) 生成 `.xcodeproj` 在 Xcode 中打开调试：

```bash
xcodegen generate
open TimeTracker.xcodeproj
```

## 自动编译与发布（GitHub Actions）

本仓库已配置基于 GitHub Actions 免费 `macos-latest` Runner 的自动编译与发布流水线（[`.github/workflows/release.yml`](.github/workflows/release.yml)）：

- 推送 `v*` 格式标签（例如 `git tag v1.1.0 && git push origin v1.1.0`），或在 GitHub 仓库的 **Actions → Release Build** 页面点击 **Run workflow** 手动触发。
- 流水线会自动执行：
  1. 编译 Universal（Apple Silicon + Intel）`TimeTracker.app`
  2. 运行 `Tests/check_bundle.py` 与 `Tests/run_checks.sh` 验证应用包与逻辑
  3. 打包 `.dmg` 安装镜像、`.zip` 压缩包与 `SHA256SUMS.txt` 校验文件
  4. 自动创建并发布 GitHub Release

## 项目结构

```text
TimeTracker/
├── .github/workflows/release.yml   # GitHub Actions 自动编译与 Release 流水线
├── Sources/
│   ├── App/                        # 应用入口、窗口管理、身份迁移与通知注册
│   ├── Models/                     # 分级休息提醒调度逻辑
│   ├── ViewModels/                 # 核心计时、闲置检测、午休与持久化管理
│   ├── Views/                      # 今日概览、专注旋钮、统计图表、设置与弹窗视图
│   └── Assets.xcassets/            # 应用图标资源
├── Resources/                      # 预编译图标目录（Assets.car）、ICNS 与构建脚本
├── Tests/                          # 调度测试、界面检查与 Bundle 完整性校验
├── build.sh                        # 命令行一键构建脚本（支持 Universal Binary）
├── project.yml                     # XcodeGen 工程配置
└── Info.plist                      # macOS Bundle 元信息
```
