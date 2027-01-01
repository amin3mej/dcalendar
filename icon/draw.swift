// Draws the icon: one picture for each day, in light and dark, and the app icon without a number.
// Apple's Icon Composer adds the glass edge. Run by scripts/app: draw <output folder> <Icon Composer's ictool>
import AppKit

let output = URL(fileURLWithPath: CommandLine.arguments[1], isDirectory: true)
let composer = CommandLine.arguments[2]

func outline(_ path: CGPath) -> String {
    var data = ""
    path.applyWithBlock { pointer in
        let part = pointer.pointee, index = Int(part.type.rawValue)
        data += ["M", "L", "Q", "C", "Z"][index]
        for point in UnsafeBufferPointer(start: part.points, count: [1, 1, 2, 3, 0][index]) {
            data += String(format: "%.2f %.2f ", point.x, point.y)
        }
    }
    return data
}

/// The day on a 1024 square. The gaps and shifts are set by eye, so each number looks centered.
func number(_ day: String) -> CGPath {
    let font = NSFont.systemFont(ofSize: 600, weight: .init(0.49), width: .compressed)
    let scale = 648 / font.capHeight, stretch = scale * 0.975
    let gap: CGFloat = day == "11" ? 81 : day.contains("1") ? 51 : 42
    let shape = CGMutablePath()
    for var code in day.utf16 {
        var glyph = CGGlyph()
        CTFontGetGlyphsForCharacters(font, &code, &glyph, 1)
        let digit = CTFontCreatePathForGlyph(font, glyph, nil)!
        let left = shape.isEmpty ? 0 : shape.boundingBoxOfPath.maxX + gap
        shape.addPath(digit, transform: CGAffineTransform(a: stretch, b: 0, c: 0, d: -scale,
                                                          tx: left - digit.boundingBoxOfPath.minX * stretch, ty: 0))
    }
    let shift: [String: CGFloat] = ["1": -33, "4": -21, "7": 8, "11": -33, "14": -28, "21": 4, "31": 6]
    let bounds = shape.boundingBoxOfPath
    var move = CGAffineTransform(translationX: 512 - bounds.midX + (shift[day] ?? (day.hasPrefix("1") ? -19 : 0)),
                                 y: 512 - bounds.midY)
    return shape.copy(using: &move)!.normalized(using: .winding)
}

/// The cut moves up for digits that it would make hard to read.
func sliced(_ shape: CGPath, lift: CGFloat) -> CGPath {
    let cut = CGMutablePath()
    cut.addLines(between: [CGPoint(x: 0, y: 696 - lift), CGPoint(x: 1024, y: 548 - lift),
                           CGPoint(x: 1024, y: 578 - lift), CGPoint(x: 0, y: 726 - lift)])
    cut.closeSubpath()
    return shape.subtracting(cut)
}

/// Writes an Icon Composer document: red with white, and coral on black in dark mode.
func write(_ shape: CGPath, to package: URL) throws {
    let assets = package.appendingPathComponent("Assets")
    try FileManager.default.createDirectory(at: assets, withIntermediateDirectories: true)
    try """
    <svg xmlns="http://www.w3.org/2000/svg" width="1024" height="1024" viewBox="0 0 1024 1024">
    <path fill="#FFFFFF" fill-rule="evenodd" d="\(outline(shape))"/>
    </svg>
    """.write(to: assets.appendingPathComponent("Slice.svg"), atomically: true, encoding: .utf8)
    try """
    {
      "fill": { "solid": "extended-srgb:0.862745,0.207843,0.180392,1" },
      "groups": [{
        "name": "Face",
        "layers": [{
          "name": "Slice", "image-name": "Slice.svg", "glass": true,
          "fill-specializations": [
            { "appearance": "tinted", "value": { "solid": "extended-srgb:1,1,1,1" } },
            { "appearance": "dark", "value": { "solid": "extended-srgb:1,0.415686,0.384314,1" } }
          ]
        }],
        "shadow": { "kind": "neutral", "opacity": 0.08 },
        "specular": true,
        "translucency": { "enabled": false, "value": 0.5 }
      }],
      "supported-platforms": { "squares": "shared" }
    }
    """.write(to: package.appendingPathComponent("icon.json"), atomically: true, encoding: .utf8)
}

/// 256 pixels is the largest size in the Dock: 128 points on a Retina screen.
func render(_ package: URL, _ mode: String, to picture: URL) throws {
    let tool = Process()
    tool.executableURL = URL(fileURLWithPath: composer)
    tool.arguments = [package.path, "--export-image", "--output-file", picture.path, "--platform", "macOS",
                      "--rendition", mode, "--width", "128", "--height", "128", "--scale", "2"]
    tool.standardOutput = FileHandle.nullDevice
    try tool.run()
    tool.waitUntilExit()
    guard tool.terminationStatus == 0, NSImage(contentsOf: picture) != nil else { fatalError("no picture: \(picture.path)") }
}

let pictures = output.appendingPathComponent("pictures")
try FileManager.default.createDirectory(at: pictures, withIntermediateDirectories: true)
// Two days at a time, because each picture starts Icon Composer once.
DispatchQueue.concurrentPerform(iterations: 2) { half in
    for day in stride(from: half + 1, through: 31, by: 2) {
        let text = String(day), package = output.appendingPathComponent("day-\(half).icon")
        let lift: CGFloat = text.hasSuffix("4") || text.hasPrefix("3") ? 65 : [5, 13].contains(day) ? 31 : 0
        try! write(sliced(number(text), lift: lift), to: package)
        try! render(package, "Default", to: pictures.appendingPathComponent("light-\(day).png"))
        try! render(package, "Dark", to: pictures.appendingPathComponent("dark-\(day).png"))
    }
}
let circle = CGPath(ellipseIn: CGRect(x: 186, y: 186, width: 652, height: 652), transform: nil)
try write(sliced(circle, lift: 0), to: output.appendingPathComponent("Dcalendar.icon"))
