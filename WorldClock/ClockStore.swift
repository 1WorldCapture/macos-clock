import Foundation
import Observation
import SwiftUI

struct ClockItem: Codable, Identifiable, Hashable {
    var id = UUID()
    var timeZoneID: String
    var label: String

    var timeZone: TimeZone { TimeZone(identifier: timeZoneID) ?? .gmt }
}

@MainActor
@Observable
final class ClockStore {
    private(set) var clocks: [ClockItem] = [] {
        didSet { defaults.set(try? JSONEncoder().encode(clocks), forKey: Self.clocksKey) }
    }
    // Each property saves only its own key: @Observable runs didSet for init assignments too.
    /// The clock shown in the menu bar; falls back to the first clock.
    private(set) var pinnedID: UUID? {
        didSet { defaults.set(pinnedID?.uuidString, forKey: Self.pinnedKey) }
    }
    /// Current time, refreshed when the minute changes.
    private(set) var now = Date()

    private let defaults: UserDefaults
    private static let clocksKey = "clocks"
    private static let pinnedKey = "pinnedClockID"
    /// Clocks a fresh install starts with; the first one is shown in the menu bar.
    static let defaultTimeZoneIDs = ["Asia/Singapore", "Europe/Paris", "America/New_York"]

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        if let data = defaults.data(forKey: Self.clocksKey) {
            clocks = (try? JSONDecoder().decode([ClockItem].self, from: data)) ?? []
        } else {
            // First launch only: a user who removes every clock keeps an empty list.
            clocks = Self.defaultTimeZoneIDs.map { ClockItem(timeZoneID: $0, label: TimeMath.cityName(for: $0)) }
        }
        pinnedID = defaults.string(forKey: Self.pinnedKey).flatMap(UUID.init)
        Task { [weak self] in
            while !Task.isCancelled {
                try? await Task.sleep(for: .seconds(1))
                self?.tick()
            }
        }
    }

    var menuBarClock: ClockItem? {
        clocks.first { $0.id == pinnedID } ?? clocks.first
    }

    func add(timeZoneID: String) {
        clocks.append(ClockItem(timeZoneID: timeZoneID, label: TimeMath.cityName(for: timeZoneID)))
    }

    func remove(_ id: UUID) {
        clocks.removeAll { $0.id == id }
        if pinnedID == id { pinnedID = nil }
    }

    func rename(_ id: UUID, to label: String) {
        guard let index = clocks.firstIndex(where: { $0.id == id }) else { return }
        let trimmed = label.trimmingCharacters(in: .whitespacesAndNewlines)
        clocks[index].label = trimmed.isEmpty ? TimeMath.cityName(for: clocks[index].timeZoneID) : trimmed
    }

    func move(fromOffsets source: IndexSet, toOffset destination: Int) {
        clocks.move(fromOffsets: source, toOffset: destination)
    }

    func pin(_ id: UUID) {
        pinnedID = id
    }

    private func tick() {
        let date = Date()
        if Int(date.timeIntervalSince1970) / 60 != Int(now.timeIntervalSince1970) / 60 {
            now = date
        }
    }
}
