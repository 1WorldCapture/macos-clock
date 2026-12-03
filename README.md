# World Clock

A native macOS menu bar app (Swift + SwiftUI, macOS 14+) that shows one chosen time zone next to the system clock. Click it to see every time zone you added, with the day ("Tomorrow"/"Yesterday") and the offset from your local time.

- Add any number of time zones in Settings, search by city or zone name, rename them, drag to reorder, and pick the one to show in the menu bar.
- Localized in English, Simplified Chinese, French, and German (`WorldClock/Localizable.xcstrings`).

## Build

```sh
brew install xcodegen   # once
xcodegen generate
xcodebuild -scheme WorldClock -derivedDataPath build test
open "build/Build/Products/Debug/World Clock.app"
```
