# TimeTracker

<p align="center">
  <img src="Resources/AppIconReference.png" width="120" height="120" alt="TimeTracker Icon" />
</p>

<p align="center">
  <strong>A lightweight, native macOS menu bar time tracker & focus companion built with SwiftUI</strong>
</p>

<p align="center">
  <a href="https://github.com/0xr1ngs/TimeTracker/releases"><img src="https://img.shields.io/github/v/release/0xr1ngs/TimeTracker?style=flat-square" alt="Latest Release" /></a>
  <a href="https://github.com/0xr1ngs/TimeTracker/actions/workflows/release.yml"><img src="https://img.shields.io/github/actions/workflow/status/0xr1ngs/TimeTracker/release.yml?style=flat-square&label=Release%20Build" alt="Release Build" /></a>
  <img src="https://img.shields.io/badge/platform-macOS%2013.0%2B-blue?style=flat-square" alt="macOS 13.0+" />
  <img src="https://img.shields.io/badge/SwiftUI-Native-orange?style=flat-square" alt="SwiftUI Native" />
</p>

<p align="center">
  <a href="README.md">简体中文</a> | English
</p>

---

**TimeTracker** is a native macOS menu bar app (`LSUIElement`, no Dock clutter) built with SwiftUI and AppKit. It quietly tracks your work and rest rhythm via screen lock/unlock and idle detection, offers progressive break reminders, a draggable rotary focus timer, and 7-day insights.

## Features

- **Minimal Menu Bar Presence**: Shows only your current session timer in the menu bar (`2h 15m`, `02:15`, or `135m`), with one-click access to the dashboard.
- **Automatic Tracking**:
  - Screen lock automatically switches to rest; unlock resumes work.
  - **Idle Auto-Detection**: Switches to rest after a configurable period of inactivity (1–60 min).
  - **Lunch Break Auto-Exemption**: Pauses tracking and reminders during your lunch window (10:00–16:00 in 30-min steps).
  - Daily stats roll over at 4:00 AM.
- **Progressive Rest Reminders**:
  - **30 min**: Quiet system notification so your flow stays uninterrupted.
  - **60 min**: Centered floating break card with a soft chime, offering **Start break** or **Remind in 10 min**.
  - Repeats every **15 min** after 1 hour; resets automatically on break, screen lock, or lunch break.
- **Today Dashboard & Rotary Focus Timer**:
  - Triple progress rings (Work, Rest, Focus), AM/PM time distribution bar, and customizable daily goals.
  - Draggable rotary dial (5–60 min) + `15 / 25 / 45 / 60 min` presets, with optional macOS Focus (Do Not Disturb) sync via Apple Shortcuts (`FocusOn` / `FocusOff`).
- **Weekly Insights & Local Privacy**:
  - 7-day Swift Charts bar chart differentiating weekdays and weekends.
  - Data stays 100% local in `~/Library/Application Support/com.antigravity.TimeTracker/records.json`, with one-click CSV export.
- **Bilingual & Native System Integration**: Instant Chinese / English toggle and native Launch at Login (`SMAppService`).

## Download & Install

Download the latest Universal (Apple Silicon + Intel) `.dmg` or `.zip` from [GitHub Releases](https://github.com/0xr1ngs/TimeTracker/releases) and drag `TimeTracker.app` into `/Applications`.

> **Requirement**: macOS 13.0 (Ventura) or later.
>
> **First Launch**: Because release builds are ad-hoc signed rather than notarized, if macOS blocks the app on first launch, run:
> ```bash
> xattr -cr /Applications/TimeTracker.app
> ```
> or allow it under **System Settings → Privacy & Security → Open Anyway**.

## Build from Source

Requires full Xcode and Python 3:

```bash
git clone https://github.com/0xr1ngs/TimeTracker.git
cd TimeTracker

# Build for current architecture
./build.sh

# Or build a Universal binary (arm64 + x86_64)
BUILD_UNIVERSAL=1 ./build.sh

# Verify bundle integrity & run checks
python3 Tests/check_bundle.py TimeTracker.app
./Tests/run_checks.sh
```

## CI/CD Release Pipeline

GitHub Actions ([`.github/workflows/release.yml`](.github/workflows/release.yml)) runs on the free `macos-latest` runner whenever a `v*` tag is pushed (or via manual **Run workflow** dispatch). It compiles a Universal binary, runs bundle and unit checks, packages `.dmg` + `.zip` + `SHA256SUMS.txt`, and publishes a GitHub Release automatically.
