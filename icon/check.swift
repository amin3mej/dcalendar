// Checks the date rules, then loads the finished plug-in like the Dock does and saves what it shows.
// Run by scripts/app: dcalendar-check <plug-in> <picture to save>
import AppKit

@main struct Check {
    @MainActor static func main() throws {
        let night = ISO8601DateFormatter().date(from: "2027-01-31T23:30:00Z")!
        func name(_ icons: String?, _ system: String?, _ zone: String = "UTC") -> String {
            picture(on: night, icons: icons, system: system, zone: TimeZone(identifier: zone)!)
        }
        precondition(name(nil, nil) == "light-31")
        precondition(name(nil, "Dark") == "light-31")
        precondition(name("RegularAutomatic", "Dark") == "dark-31")
        precondition(name("RegularAutomatic", nil) == "light-31")
        precondition(name("RegularDark", nil) == "dark-31")
        precondition(name("RegularDark", nil, "Europe/Amsterdam") == "dark-1")

        let bundle = Bundle(path: CommandLine.arguments[1])!
        for day in 1...31 {
            for mode in ["light", "dark"] {
                let file = try Data(contentsOf: bundle.url(forResource: "\(mode)-\(day)", withExtension: "png")!)
                precondition(NSBitmapImageRep(data: file)?.pixelsWide == 256, "\(mode)-\(day) is damaged")
            }
        }
        let plugin = (bundle.principalClass as! NSObject.Type).init() as! NSDockTilePlugIn
        let tile = NSApplication.shared.dockTile
        plugin.setDockTile(tile)
        func shown() -> Data {
            let face = tile.contentView!
            let image = face.bitmapImageRepForCachingDisplay(in: face.bounds)!
            face.cacheDisplay(in: face.bounds, to: image)
            return image.representation(using: .png, properties: [:])!
        }
        try shown().write(to: URL(fileURLWithPath: CommandLine.arguments[2]))

        // A new system style must show without any other event. These values are only for this program.
        func set(_ icons: String, _ system: String) -> Data {
            UserDefaults.standard.set(icons, forKey: "AppleIconAppearanceTheme")
            UserDefaults.standard.set(system, forKey: "AppleInterfaceStyle")
            RunLoop.main.run(until: Date().addingTimeInterval(0.3))
            return shown()
        }
        defer { UserDefaults.standard.removePersistentDomain(forName: ProcessInfo.processInfo.processName) }
        let light = set("RegularAutomatic", "Light")
        precondition(set("RegularAutomatic", "Dark") != light, "the icon stayed light")
        precondition(set("RegularLight", "Dark") == light, "the icon stayed dark")
        plugin.setDockTile(nil)
    }
}
