**English** | [简体中文](README.zh-CN.md) | [Deutsch](README.de.md) | [Français](README.fr.md)

# World Clock

A native macOS menu bar app for people who work with teams in other time zones. The system clock shows your local time; World Clock puts one more time zone of your choice right next to it, so you never have to work out time differences in your head.

## Features

- **One extra clock in the menu bar**, e.g. `Singapore 11:44`, kept short to save space.
- **Click it to see all your time zones**, each with its local time, date, and weekday.
- **Add as many time zones as you like**: search by city or time zone name, rename them, drag to reorder, and pick the one shown in the menu bar.
- **Always 24-hour time**, so the menu bar never needs AM/PM.
- **Starts with Singapore, Paris, and New York** on first launch.
- **Four languages**: English, Simplified Chinese, French, and German. The app follows the system language, or you can pick one in Settings; the switch takes effect immediately.
- **Launches at login** by default; turn it off in Settings.
- Daylight saving time is handled automatically by the system time zone database.

## Requirements

- macOS 14 Sonoma or later
- To build: Xcode and [XcodeGen](https://github.com/yonaskolb/XcodeGen)

## Build and run

```sh
brew install xcodegen          # once
xcodegen generate              # creates WorldClock.xcodeproj from project.yml
xcodebuild -scheme WorldClock -destination 'platform=macOS' -derivedDataPath build test
open "build/Build/Products/Debug/World Clock.app"
```

To keep the app, copy `World Clock.app` to `/Applications`. Builds are ad-hoc signed, so on another Mac you may need to allow the app in System Settings › Privacy & Security the first time.

## Usage

- Click the clock in the menu bar to open the list. Click a row to show that time zone in the menu bar.
- Choose **Settings…** to add, rename, reorder, or remove time zones, change the language, or turn launch at login on or off.
- If you use a menu bar manager such as Hidden Bar or Bartender, make sure it does not hide World Clock.
