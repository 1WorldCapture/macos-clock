import AppKit
import SwiftUI

@main
struct WorldClockApp: App {
    @State private var store = ClockStore()
    @AppStorage(AppLanguage.storageKey) private var language = ""

    private var locale: Locale { AppLanguage.locale(for: language) }

    var body: some Scene {
        MenuBarExtra {
            MenuContentView()
                .environment(store)
                .environment(\.locale, locale)
        } label: {
            MenuBarLabel()
                .environment(store)
                .environment(\.locale, locale)
        }
        .menuBarExtraStyle(.window)

        Window("World Clock Settings", id: "settings") {
            SettingsView()
                .environment(store)
                .environment(\.locale, locale)
        }
        .windowResizability(.contentSize)
    }
}

/// The single clock shown next to the system clock.
struct MenuBarLabel: View {
    @Environment(ClockStore.self) private var store
    @Environment(\.locale) private var locale

    var body: some View {
        if let clock = store.menuBarClock {
            Text(verbatim: "\(clock.label) \(TimeMath.time(store.now, in: clock.timeZone, locale: locale))")
        } else {
            Image(systemName: "globe")
        }
    }
}

/// The in-app language choice. An empty code follows the system language.
enum AppLanguage {
    static let storageKey = "appLanguage"
    /// Language names are shown in their own language so anyone can find theirs.
    static let choices: [(code: String, name: String)] = [
        ("en", "English"), ("zh-Hans", "简体中文"), ("fr", "Français"), ("de", "Deutsch"),
    ]

    static func locale(for code: String) -> Locale {
        code.isEmpty ? .autoupdatingCurrent : Locale(identifier: code)
    }

    /// Makes system-provided text (window titles, standard menus) follow the choice from the next launch.
    static func apply(_ code: String) {
        if code.isEmpty {
            UserDefaults.standard.removeObject(forKey: "AppleLanguages")
        } else {
            UserDefaults.standard.set([code], forKey: "AppleLanguages")
        }
    }
}

@MainActor
func openSettingsWindow(_ openWindow: OpenWindowAction) {
    openWindow(id: "settings")
    NSApp.activate()
}
