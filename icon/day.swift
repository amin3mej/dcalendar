// Chooses the picture for a moment in time.
import Foundation

/// shortcut: tinted and clear icons show as light or dark, draw them when the owner uses that style.
func picture(on date: Date, icons: String?, system: String?, zone: TimeZone = .current) -> String {
    var calendar = Calendar(identifier: .gregorian)
    calendar.timeZone = zone
    let icons = icons ?? ""
    let dark = icons.hasSuffix("Automatic") ? system == "Dark" : icons.hasSuffix("Dark")
    return "\(dark ? "dark" : "light")-\(calendar.component(.day, from: date))"
}
