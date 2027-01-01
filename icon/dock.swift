// Shows today's number in the Dock. macOS loads this plug-in itself, so it also works while Dcalendar is closed.
import AppKit

@objc(DcalendarDock) final class DcalendarDock: NSObject, NSDockTilePlugIn {
    private var tile: NSDockTile?
    private var theme: NSKeyValueObservation?

    override init() {
        super.init()
        // Also posted when a new time zone or a wake from sleep changes the day.
        NotificationCenter.default.addObserver(self, selector: #selector(changed), name: .NSCalendarDayChanged, object: nil)
        DistributedNotificationCenter.default().addObserver(
            self, selector: #selector(changed), name: .init("AppleInterfaceThemeChangedNotification"), object: nil)
        theme = UserDefaults.standard.observe(\.AppleIconAppearanceTheme) { [weak self] _, _ in self?.changed() }
    }

    func setDockTile(_ tile: NSDockTile?) {
        self.tile = tile
        show()
    }

    /// The day change arrives on another thread.
    @objc private func changed() {
        DispatchQueue.main.async { self.show() }
    }

    private func show() {
        guard let tile else { return }
        let name = picture(on: Date(), icons: UserDefaults.standard.AppleIconAppearanceTheme,
                           system: UserDefaults.standard.string(forKey: "AppleInterfaceStyle"))
        // Without a picture the Dock keeps the normal app icon.
        let file = Bundle(for: Self.self).url(forResource: name, withExtension: "png")
        tile.contentView = file.flatMap(NSImage.init(contentsOf:)).map(Face.init)
        tile.display()
    }
}

/// macOS icons fill 824 of 1024 points. The rest is an empty edge.
private final class Face: NSView {
    private let image: NSImage
    init(_ image: NSImage) {
        self.image = image
        super.init(frame: NSRect(x: 0, y: 0, width: 128, height: 128))
    }
    required init?(coder: NSCoder) { nil }
    override func draw(_ dirtyRect: NSRect) {
        image.draw(in: bounds.insetBy(dx: bounds.width * 100 / 1024, dy: bounds.height * 100 / 1024))
    }
}

private extension UserDefaults {
    @objc dynamic var AppleIconAppearanceTheme: String? { string(forKey: "AppleIconAppearanceTheme") }
}
