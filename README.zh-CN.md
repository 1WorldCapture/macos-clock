[English](README.md) | **简体中文** | [Deutsch](README.de.md) | [Français](README.fr.md)

# World Clock 世界时钟

一款原生 macOS 菜单栏应用，适合需要和不同时区团队协作的人。系统时钟显示你的本地时间，World Clock 在它旁边再显示一个你选定的时区，从此不用再心算时差。

## 功能

- **菜单栏只多显示一个时钟**，例如 `Singapore 11:44`，尽量节省空间。
- **点击即可查看所有时区**，每个时区显示当地的时间、日期和星期。
- **时区数量不限**：可按城市或时区名称搜索，可以改名、拖动排序，并选择显示在菜单栏上的那一个。
- **始终使用 24 小时制**，菜单栏不需要显示 AM/PM。
- **首次启动默认包含新加坡、巴黎和纽约**。
- **支持四种语言**：英文、简体中文、法文和德文。默认跟随系统语言，也可以在设置中手动选择，切换后立即生效。
- **默认开机自动启动**，可在设置中关闭。
- 夏令时由系统时区数据库自动处理。

## 系统要求

- macOS 14 Sonoma 或更高版本
- 构建需要：Xcode 和 [XcodeGen](https://github.com/yonaskolb/XcodeGen)

## 构建与运行

```sh
brew install xcodegen          # 只需一次
xcodegen generate              # 根据 project.yml 生成 WorldClock.xcodeproj
xcodebuild -scheme WorldClock -destination 'platform=macOS' -derivedDataPath build test
open "build/Build/Products/Debug/World Clock.app"
```

如需长期使用，把 `World Clock.app` 拷贝到 `/应用程序`。构建产物是临时（ad-hoc）签名，在其他 Mac 上首次打开时，可能需要在“系统设置 › 隐私与安全性”中允许运行。

## 使用方法

- 点击菜单栏上的时钟打开列表；点击某一行，就把该时区显示到菜单栏上。
- 选择 **设置…** 可以添加、改名、排序或删除时区，切换语言，以及开关开机自动启动。
- 如果你使用 Hidden Bar、Bartender 等菜单栏管理工具，请确认 World Clock 没有被隐藏。
