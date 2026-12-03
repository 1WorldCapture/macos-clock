import Foundation

/// Time-zone formatting used by the UI.
enum TimeMath {
    /// Default display name for a zone identifier, e.g. "America/New_York" -> "New York".
    static func cityName(for identifier: String) -> String {
        (identifier.split(separator: "/").last.map(String.init) ?? identifier)
            .replacingOccurrences(of: "_", with: " ")
    }

    /// 24-hour time in the given zone, e.g. "04:05", whatever the region's 12/24-hour setting.
    static func time(_ date: Date, in zone: TimeZone, locale: Locale = .autoupdatingCurrent) -> String {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = zone
        let style = Date.VerbatimFormatStyle(
            format: "\(hour: .twoDigits(clock: .twentyFourHour, hourCycle: .zeroBased)):\(minute: .twoDigits)",
            locale: locale, timeZone: zone, calendar: calendar)
        return date.formatted(style)
    }

    /// Localized date and weekday in the given zone, e.g. "Fri, Dec 4" / "12月4日 周五".
    static func date(_ date: Date, in zone: TimeZone, locale: Locale = .autoupdatingCurrent) -> String {
        date.formatted(Date.FormatStyle(locale: locale, timeZone: zone).month(.abbreviated).day().weekday(.abbreviated))
    }

    /// Localized generic zone name, e.g. "Central European Time" / "中欧时间".
    static func zoneName(_ zone: TimeZone, locale: Locale = .autoupdatingCurrent) -> String {
        zone.localizedName(for: .generic, locale: locale) ?? zone.identifier
    }
}
