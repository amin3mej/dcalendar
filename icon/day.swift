import Foundation

func picture(on date: Date, icons: String?, system: String?, zone: TimeZone = .current) -> String {
    var calendar = Calendar(identifier: .gregorian)
    calendar.timeZone = zone
    let icons = icons ?? ""
    let dark = icons.hasSuffix("Automatic") ? system == "Dark" : icons.hasSuffix("Dark")
    return "\(dark ? "dark" : "light")-\(calendar.component(.day, from: date))"
}
