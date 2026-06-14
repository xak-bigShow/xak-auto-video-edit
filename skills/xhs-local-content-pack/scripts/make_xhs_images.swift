import AppKit
import Foundation

struct Label {
    let text: String
    let x: CGFloat
    let y: CGFloat
}

struct Job {
    let source: String
    let output: String
    let title: String?
    let subtitle: String?
    let labels: [Label]
    let focusY: CGFloat
}

let root = URL(fileURLWithPath: FileManager.default.currentDirectoryPath)
let canvas = CGSize(width: 1080, height: 1440)

func url(_ path: String) -> URL {
    root.appendingPathComponent(path)
}

func loadImage(_ path: String) -> NSImage {
    guard let image = NSImage(contentsOf: url(path)) else {
        fatalError("Cannot load image: \(path)")
    }
    return image
}

func sourceRect(for image: NSImage, focusY: CGFloat) -> CGRect {
    let src = image.size
    let targetRatio = canvas.width / canvas.height
    let srcRatio = src.width / src.height

    if srcRatio > targetRatio {
        let width = src.height * targetRatio
        return CGRect(x: max(0, (src.width - width) / 2), y: 0, width: width, height: src.height)
    }

    let height = src.width / targetRatio
    let extra = max(0, src.height - height)
    let y = min(max(extra * focusY, 0), extra)
    return CGRect(x: 0, y: y, width: src.width, height: height)
}

func drawTopGradient() {
    guard let ctx = NSGraphicsContext.current?.cgContext else { return }
    let colors = [
        NSColor.black.withAlphaComponent(0.46).cgColor,
        NSColor.black.withAlphaComponent(0.16).cgColor,
        NSColor.black.withAlphaComponent(0.00).cgColor
    ] as CFArray
    let locations: [CGFloat] = [0, 0.56, 1]
    guard let gradient = CGGradient(colorsSpace: CGColorSpaceCreateDeviceRGB(), colors: colors, locations: locations) else { return }
    ctx.drawLinearGradient(
        gradient,
        start: CGPoint(x: 0, y: canvas.height),
        end: CGPoint(x: 0, y: canvas.height * 0.48),
        options: []
    )
}

func drawCoverText(title: String, subtitle: String?) {
    let paragraph = NSMutableParagraphStyle()
    paragraph.alignment = .left
    paragraph.lineBreakMode = .byWordWrapping

    let titleAttrs: [NSAttributedString.Key: Any] = [
        .font: NSFont.systemFont(ofSize: 76, weight: .semibold),
        .foregroundColor: NSColor.white,
        .paragraphStyle: paragraph
    ]
    let subtitleAttrs: [NSAttributedString.Key: Any] = [
        .font: NSFont.systemFont(ofSize: 38, weight: .medium),
        .foregroundColor: NSColor.white.withAlphaComponent(0.92),
        .paragraphStyle: paragraph
    ]

    NSString(string: title).draw(in: CGRect(x: 72, y: 1040, width: 840, height: 220), withAttributes: titleAttrs)
    if let subtitle, !subtitle.isEmpty {
        NSString(string: subtitle).draw(in: CGRect(x: 72, y: 980, width: 840, height: 70), withAttributes: subtitleAttrs)
    }
}

func drawLabel(_ label: Label) {
    let attrs: [NSAttributedString.Key: Any] = [
        .font: NSFont.systemFont(ofSize: 32, weight: .semibold),
        .foregroundColor: NSColor.white
    ]
    let text = NSString(string: label.text)
    let size = text.size(withAttributes: attrs)
    let rect = CGRect(x: label.x, y: label.y, width: size.width + 46, height: size.height + 24)
    NSColor.black.withAlphaComponent(0.36).setFill()
    NSBezierPath(roundedRect: rect, xRadius: 22, yRadius: 22).fill()
    text.draw(at: CGPoint(x: label.x + 23, y: label.y + 12), withAttributes: attrs)
}

func render(_ job: Job) {
    let image = loadImage(job.source)
    let rep = NSBitmapImageRep(
        bitmapDataPlanes: nil,
        pixelsWide: Int(canvas.width),
        pixelsHigh: Int(canvas.height),
        bitsPerSample: 8,
        samplesPerPixel: 4,
        hasAlpha: true,
        isPlanar: false,
        colorSpaceName: .deviceRGB,
        bytesPerRow: 0,
        bitsPerPixel: 0
    )!

    NSGraphicsContext.saveGraphicsState()
    NSGraphicsContext.current = NSGraphicsContext(bitmapImageRep: rep)
    NSColor.black.setFill()
    CGRect(origin: .zero, size: canvas).fill()
    image.draw(in: CGRect(origin: .zero, size: canvas), from: sourceRect(for: image, focusY: job.focusY), operation: .copy, fraction: 1)

    if let title = job.title {
        drawTopGradient()
        drawCoverText(title: title, subtitle: job.subtitle)
    }
    for label in job.labels {
        drawLabel(label)
    }
    NSGraphicsContext.restoreGraphicsState()

    guard let data = rep.representation(using: .jpeg, properties: [.compressionFactor: 0.92]) else {
        fatalError("Cannot encode output: \(job.output)")
    }
    let out = url(job.output)
    try! FileManager.default.createDirectory(at: out.deletingLastPathComponent(), withIntermediateDirectories: true)
    try! data.write(to: out)
}

// Replace this array for each project. Normalize problematic JPEGs with:
// sips -s format jpeg input.jpg --out normalized.jpg
let jobs: [Job] = [
    // Job(source: "output/YYYY-MM-DD/小红书/01/images/01.jpg",
    //     output: "output/YYYY-MM-DD/小红书/01/xhs_images/01_封面.jpg",
    //     title: "后湖边\n茶饮 + 烧鸟",
    //     subtitle: "傍晚来坐一会儿",
    //     labels: [],
    //     focusY: 0.45)
]

for job in jobs {
    render(job)
    print(job.output)
}
