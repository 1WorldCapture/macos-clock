[English](README.md) | [简体中文](README.zh-CN.md) | **Deutsch** | [Français](README.fr.md)

# World Clock – Weltuhr

Eine native macOS-App für die Menüleiste – für alle, die mit Teams in anderen Zeitzonen arbeiten. Die Systemuhr zeigt deine Ortszeit; World Clock zeigt direkt daneben eine weitere Zeitzone deiner Wahl, damit du Zeitunterschiede nie mehr im Kopf ausrechnen musst.

## Funktionen

- **Eine zusätzliche Uhr in der Menüleiste**, z. B. `Singapore 11:44`, möglichst platzsparend.
- **Ein Klick zeigt alle deine Zeitzonen**, jeweils mit Ortszeit, Datum und Wochentag.
- **Beliebig viele Zeitzonen**: Suche nach Stadt oder Zeitzonenname, umbenennen, per Drag & Drop sortieren und auswählen, welche in der Menüleiste erscheint.
- **Immer 24-Stunden-Format**, die Menüleiste braucht kein AM/PM.
- **Beim ersten Start mit Singapur, Paris und New York** vorbelegt.
- **Vier Sprachen**: Englisch, vereinfachtes Chinesisch, Französisch und Deutsch. Die App folgt der Systemsprache, oder du wählst eine Sprache in den Einstellungen; der Wechsel wirkt sofort.
- **Startet standardmäßig beim Anmelden**; das lässt sich in den Einstellungen abschalten.
- Sommer- und Winterzeit werden automatisch über die Zeitzonendatenbank des Systems berücksichtigt.

## Voraussetzungen

- macOS 14 Sonoma oder neuer
- Zum Bauen: Xcode und [XcodeGen](https://github.com/yonaskolb/XcodeGen)

## Bauen und starten

```sh
brew install xcodegen          # einmalig
xcodegen generate              # erzeugt WorldClock.xcodeproj aus project.yml
xcodebuild -scheme WorldClock -destination 'platform=macOS' -derivedDataPath build test
open "build/Build/Products/Debug/World Clock.app"
```

Um die App dauerhaft zu nutzen, kopiere `World Clock.app` nach `/Programme`. Builds sind ad hoc signiert; auf einem anderen Mac musst du die App beim ersten Start eventuell unter Systemeinstellungen › Datenschutz & Sicherheit erlauben.

## Verwendung

- Klicke auf die Uhr in der Menüleiste, um die Liste zu öffnen. Klicke auf eine Zeile, um diese Zeitzone in der Menüleiste anzuzeigen.
- Unter **Einstellungen…** kannst du Zeitzonen hinzufügen, umbenennen, sortieren oder entfernen, die Sprache ändern und den Start beim Anmelden ein- oder ausschalten.
- Wenn du einen Menüleisten-Manager wie Hidden Bar oder Bartender verwendest, achte darauf, dass World Clock nicht ausgeblendet wird.
