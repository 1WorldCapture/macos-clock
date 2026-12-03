import SwiftUI

struct SettingsView: View {
    @Environment(ClockStore.self) private var store
    @AppStorage(AppLanguage.storageKey) private var language = ""
    @State private var showingPicker = false
    @State private var launchAtLogin = LaunchAtLogin.isEnabled

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Picker("Language", selection: $language) {
                    Text("System").tag("")
                    Divider()
                    ForEach(AppLanguage.choices, id: \.code) { choice in
                        Text(verbatim: choice.name).tag(choice.code)
                    }
                }
                .fixedSize()
                .onChange(of: language) { AppLanguage.apply(language) }

                Spacer()

                Toggle("Launch at login", isOn: $launchAtLogin)
                    .onChange(of: launchAtLogin) {
                        LaunchAtLogin.setEnabled(launchAtLogin)
                        // Show the real state if the system refused the change.
                        launchAtLogin = LaunchAtLogin.isEnabled
                    }
            }
            // The user may also change it in System Settings › General › Login Items.
            .onAppear { launchAtLogin = LaunchAtLogin.isEnabled }

            if store.clocks.isEmpty {
                ContentUnavailableView("No clocks yet", systemImage: "globe")
                    .frame(maxHeight: .infinity)
            } else {
                List {
                    ForEach(store.clocks) { clock in
                        SettingsRow(clock: clock, isPinned: clock.id == store.menuBarClock?.id)
                    }
                    .onMove { store.move(fromOffsets: $0, toOffset: $1) }
                }
                .listStyle(.bordered)
                .alternatingRowBackgrounds()
            }

            HStack {
                Text("Drag to reorder. The pinned clock is shown in the menu bar.")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                Spacer()
                Button("Add Time Zone…") { showingPicker = true }
            }
        }
        .padding()
        .frame(width: 560, height: 420)
        .sheet(isPresented: $showingPicker) {
            TimeZonePicker { store.add(timeZoneID: $0) }
        }
    }
}

private struct SettingsRow: View {
    @Environment(ClockStore.self) private var store
    let clock: ClockItem
    let isPinned: Bool
    @Environment(\.locale) private var locale
    @State private var draft = ""
    @FocusState private var editing: Bool

    var body: some View {
        HStack(spacing: 10) {
            Button { store.pin(clock.id) } label: {
                Image(systemName: isPinned ? "menubar.rectangle" : "circle")
                    .foregroundStyle(isPinned ? Color.accentColor : Color.secondary)
                    .frame(width: 18)
            }
            .buttonStyle(.borderless)
            .help(Text("Show in menu bar"))

            VStack(alignment: .leading, spacing: 2) {
                TextField("Name", text: $draft)
                    .textFieldStyle(.plain)
                    .font(.headline)
                    .focused($editing)
                    .onSubmit(commit)
                Text(verbatim: "\(TimeMath.zoneName(clock.timeZone, locale: locale)) · \(clock.timeZoneID)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Text(verbatim: TimeMath.time(store.now, in: clock.timeZone, locale: locale))
                .monospacedDigit()

            Button { store.remove(clock.id) } label: {
                Image(systemName: "minus.circle")
            }
            .buttonStyle(.borderless)
            .help(Text("Remove"))
        }
        .padding(.vertical, 3)
        .onAppear { draft = clock.label }
        .onChange(of: editing) { if !editing { commit() } }
    }

    private func commit() {
        store.rename(clock.id, to: draft)
        draft = store.clocks.first { $0.id == clock.id }?.label ?? draft
    }
}

private struct TimeZonePicker: View {
    let onPick: (String) -> Void
    @Environment(\.dismiss) private var dismiss
    @Environment(\.locale) private var locale
    @State private var query = ""

    private var matches: [String] {
        let all = TimeZone.knownTimeZoneIdentifiers
        let q = query.trimmingCharacters(in: .whitespaces)
        guard !q.isEmpty else { return all }
        return all.filter { id in
            id.localizedStandardContains(q)
                || TimeMath.cityName(for: id).localizedStandardContains(q)
                || TimeZone(identifier: id).map { TimeMath.zoneName($0, locale: locale).localizedStandardContains(q) } == true
        }
    }

    var body: some View {
        VStack(spacing: 10) {
            TextField("Search city or time zone", text: $query)
                .textFieldStyle(.roundedBorder)

            let results = matches
            if results.isEmpty {
                ContentUnavailableView("No matching time zones", systemImage: "magnifyingglass")
                    .frame(maxHeight: .infinity)
            } else {
                List(results, id: \.self) { id in
                    let zone = TimeZone(identifier: id) ?? .gmt
                    Button {
                        onPick(id)
                        dismiss()
                    } label: {
                        HStack {
                            VStack(alignment: .leading, spacing: 2) {
                                Text(verbatim: TimeMath.cityName(for: id))
                                Text(verbatim: "\(TimeMath.zoneName(zone, locale: locale)) · \(id)")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                            Spacer()
                            Text(verbatim: TimeMath.time(Date(), in: zone, locale: locale))
                                .monospacedDigit()
                                .foregroundStyle(.secondary)
                        }
                        .contentShape(.rect)
                    }
                    .buttonStyle(.plain)
                }
            }

            HStack {
                Spacer()
                Button("Cancel", role: .cancel) { dismiss() }
                    .keyboardShortcut(.cancelAction)
            }
        }
        .padding()
        .frame(width: 440, height: 460)
    }
}
