import AppKit
import SwiftUI

/// The panel that opens when the menu bar item is clicked.
struct MenuContentView: View {
    @Environment(ClockStore.self) private var store
    @Environment(\.openWindow) private var openWindow

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            if store.clocks.isEmpty {
                VStack(spacing: 6) {
                    Image(systemName: "globe")
                        .font(.largeTitle)
                        .foregroundStyle(.secondary)
                    Text("No clocks yet")
                        .font(.headline)
                    Text("Add a time zone in Settings.")
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity)
                .padding(20)
            } else {
                ForEach(store.clocks) { clock in
                    ClockRow(clock: clock, now: store.now, isPinned: clock.id == store.menuBarClock?.id) {
                        store.pin(clock.id)
                    }
                }
            }

            Divider()
                .padding(.vertical, 4)

            HStack {
                Button("Settings…") { openSettingsWindow(openWindow) }
                Spacer()
                Button("Quit") { NSApp.terminate(nil) }
            }
            .buttonStyle(.borderless)
            .padding(.horizontal, 14)
            .padding(.vertical, 4)
        }
        .padding(.vertical, 6)
        .frame(width: 320)
    }
}

private struct ClockRow: View {
    let clock: ClockItem
    let now: Date
    let isPinned: Bool
    let pin: () -> Void
    @Environment(\.locale) private var locale
    @State private var hovering = false

    var body: some View {
        Button(action: pin) {
            HStack(alignment: .center, spacing: 10) {
                Image(systemName: isPinned ? "menubar.rectangle" : "circle")
                    .foregroundStyle(isPinned ? Color.accentColor : Color.secondary.opacity(0.4))
                    .frame(width: 18)
                VStack(alignment: .leading, spacing: 2) {
                    Text(verbatim: clock.label)
                        .font(.headline)
                    Text(verbatim: TimeMath.date(now, in: clock.timeZone, locale: locale))
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
                Spacer()
                Text(verbatim: TimeMath.time(now, in: clock.timeZone, locale: locale))
                    .font(.title2.monospacedDigit())
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(hovering ? Color.primary.opacity(0.08) : .clear, in: .rect(cornerRadius: 6))
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .padding(.horizontal, 4)
        .onHover { hovering = $0 }
        .help(Text("Show in menu bar"))
    }
}
