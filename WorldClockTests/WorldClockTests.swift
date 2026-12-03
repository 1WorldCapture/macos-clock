import Foundation
import Testing
@testable import WorldClock

struct TimeMathTests {
    private let singapore = TimeZone(identifier: "Asia/Singapore")!

    private func utc(_ string: String) -> Date {
        try! Date(string, strategy: .iso8601)
    }

    @Test func timeIsAlways24HourInTheClockZone() {
        // 20:05 UTC on Dec 3 is 04:05 on Dec 4 in Singapore; en_US would normally say "4:05 AM".
        let date = utc("2026-12-03T20:05:00Z")
        #expect(TimeMath.time(date, in: singapore, locale: Locale(identifier: "en_US")) == "04:05")
        #expect(TimeMath.time(utc("2026-12-03T09:30:00Z"), in: singapore, locale: Locale(identifier: "en_US")) == "17:30")
    }

    @Test func dateAndWeekdayAreThoseOfTheClockZone() {
        // Still Thursday Dec 3 in UTC and the Americas, but already Friday Dec 4 in Singapore.
        let date = utc("2026-12-03T20:05:00Z")
        #expect(TimeMath.date(date, in: singapore, locale: Locale(identifier: "en_US")) == "Fri, Dec 4")
        #expect(TimeMath.date(date, in: singapore, locale: Locale(identifier: "zh-Hans")) == "12月4日 周五")
        #expect(TimeMath.date(date, in: .gmt, locale: Locale(identifier: "de")) == "Do. 3. Dez.")
    }

    @Test func cityNames() {
        #expect(TimeMath.cityName(for: "America/Argentina/Buenos_Aires") == "Buenos Aires")
        #expect(TimeMath.cityName(for: "UTC") == "UTC")
    }
}

@MainActor
struct ClockStoreTests {
    private func freshDefaults() -> UserDefaults {
        let name = "WorldClockTests-\(UUID())"
        return UserDefaults(suiteName: name)!
    }

    @Test func firstLaunchStartsWithDefaultClocksOnlyOnce() {
        let defaults = freshDefaults()
        let store = ClockStore(defaults: defaults)
        #expect(store.clocks.map(\.label) == ["Singapore", "Paris", "New York"])
        #expect(store.menuBarClock?.timeZoneID == "Asia/Singapore")

        for clock in store.clocks { store.remove(clock.id) }
        let reloaded = ClockStore(defaults: defaults)
        #expect(reloaded.clocks.isEmpty)
        #expect(reloaded.menuBarClock == nil)
    }

    @Test func persistsClocksOrderAndPin() {
        let defaults = freshDefaults()
        let store = ClockStore(defaults: defaults)
        store.move(fromOffsets: [2], toOffset: 0)
        store.add(timeZoneID: "Asia/Tokyo")
        store.pin(store.clocks[2].id)
        store.rename(store.clocks[3].id, to: "  Tokyo office ")

        let reloaded = ClockStore(defaults: defaults)
        #expect(reloaded.clocks.map(\.timeZoneID) == ["America/New_York", "Asia/Singapore", "Europe/Paris", "Asia/Tokyo"])
        #expect(reloaded.clocks[3].label == "Tokyo office")
        #expect(reloaded.menuBarClock?.timeZoneID == "Europe/Paris")
    }

    @Test func removingPinnedClockFallsBackToFirst() {
        let store = ClockStore(defaults: freshDefaults())
        store.pin(store.clocks[1].id)
        store.remove(store.clocks[1].id)
        #expect(store.menuBarClock?.timeZoneID == "Asia/Singapore")
    }

    @Test func emptyRenameRestoresCityName() {
        let store = ClockStore(defaults: freshDefaults())
        store.add(timeZoneID: "America/Sao_Paulo")
        store.rename(store.clocks[3].id, to: "   ")
        #expect(store.clocks[3].label == "Sao Paulo")
    }
}
