import AppKit

extension NSImage {
    static let sideEye: NSImage = {
        let image = NSImage(size: NSSize(width: 18, height: 18), flipped: true) { _ in
            let shape = NSBezierPath()
            shape.windingRule = .evenOdd
            shape.move(to: NSPoint(x: 2, y: 2))
            shape.line(to: NSPoint(x: 16, y: 2))
            shape.line(to: NSPoint(x: 16, y: 11.5))
            shape.line(to: NSPoint(x: 11.5, y: 16))
            shape.line(to: NSPoint(x: 2, y: 16))
            shape.close()
            for x in [4.0, 9.6] {
                shape.appendOval(in: NSRect(x: x, y: 5, width: 4.4, height: 4.4))
                shape.appendOval(in: NSRect(x: x + 2.2, y: 6.1, width: 2.2, height: 2.2))
            }
            shape.appendRoundedRect(NSRect(x: 5.5, y: 11.8, width: 4.5, height: 1.4), xRadius: 0.7, yRadius: 0.7)
            NSColor.black.setFill()
            shape.fill()
            return true
        }
        image.isTemplate = true
        image.accessibilityDescription = appName
        return image
    }()
}
