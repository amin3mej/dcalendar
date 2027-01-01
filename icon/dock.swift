import AppKit

@objc(DcalendarDock) final class DcalendarDock: NSObject, NSDockTilePlugIn {
    private var tile: NSDockTile?
    private var styles: [NSKeyValueObservation] = []

    override init() {
        super.init()
        NotificationCenter.default.addObserver(self, selector: #selector(changed), name: .NSCalendarDayChanged, object: nil)
        styles = [\UserDefaults.AppleIconAppearanceTheme, \.AppleInterfaceStyle].map {
            UserDefaults.standard.observe($0) { [weak self] _, _ in self?.changed() }
        }
    }

    func setDockTile(_ tile: NSDockTile?) {
        self.tile = tile
        show()
    }

    @objc private func changed() {
        DispatchQueue.main.async { self.show() }
    }

    private func show() {
        guard let tile else { return }
        let name = picture(on: Date(), icons: UserDefaults.standard.AppleIconAppearanceTheme,
                           system: UserDefaults.standard.AppleInterfaceStyle)
        let file = Bundle(for: Self.self).url(forResource: name, withExtension: "png")
        tile.contentView = file.flatMap(NSImage.init(contentsOf:)).map(Face.init)
        tile.display()
    }
}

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
    @objc dynamic var AppleInterfaceStyle: String? { string(forKey: "AppleInterfaceStyle") }
}
