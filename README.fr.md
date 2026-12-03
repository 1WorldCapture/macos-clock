[English](README.md) | [简体中文](README.zh-CN.md) | [Deutsch](README.de.md) | **Français**

# World Clock – Horloge mondiale

Une application native pour la barre des menus de macOS, pensée pour celles et ceux qui travaillent avec des équipes dans d’autres fuseaux horaires. L’horloge du système affiche votre heure locale ; World Clock affiche juste à côté un autre fuseau horaire de votre choix, pour ne plus jamais calculer les décalages de tête.

## Fonctionnalités

- **Une seule horloge supplémentaire dans la barre des menus**, par exemple `Singapore 11:44`, pour économiser de la place.
- **Un clic affiche tous vos fuseaux horaires**, chacun avec son heure, sa date et son jour de la semaine.
- **Autant de fuseaux horaires que vous voulez** : recherche par ville ou par nom de fuseau, renommage, réorganisation par glisser-déposer et choix de celui affiché dans la barre des menus.
- **Toujours au format 24 heures**, la barre des menus n’a jamais besoin d’AM/PM.
- **Singapour, Paris et New York** sont présents au premier lancement.
- **Quatre langues** : anglais, chinois simplifié, français et allemand. L’application suit la langue du système, ou vous en choisissez une dans les Réglages ; le changement est immédiat.
- **Se lance à l’ouverture de session** par défaut ; désactivable dans les Réglages.
- L’heure d’été est gérée automatiquement par la base de fuseaux horaires du système.

## Configuration requise

- macOS 14 Sonoma ou version ultérieure
- Pour compiler : Xcode et [XcodeGen](https://github.com/yonaskolb/XcodeGen)

## Compiler et lancer

```sh
brew install xcodegen          # une seule fois
xcodegen generate              # crée WorldClock.xcodeproj à partir de project.yml
xcodebuild -scheme WorldClock -destination 'platform=macOS' -derivedDataPath build test
open "build/Build/Products/Debug/World Clock.app"
```

Pour garder l’application, copiez `World Clock.app` dans `/Applications`. Les compilations ont une signature ad hoc ; sur un autre Mac, il faudra peut-être autoriser l’application au premier lancement dans Réglages Système › Confidentialité et sécurité.

## Utilisation

- Cliquez sur l’horloge dans la barre des menus pour ouvrir la liste. Cliquez sur une ligne pour afficher ce fuseau horaire dans la barre des menus.
- Choisissez **Réglages…** pour ajouter, renommer, réorganiser ou supprimer des fuseaux horaires, changer de langue ou activer et désactiver le lancement à l’ouverture de session.
- Si vous utilisez un gestionnaire de barre des menus comme Hidden Bar ou Bartender, vérifiez qu’il ne masque pas World Clock.
