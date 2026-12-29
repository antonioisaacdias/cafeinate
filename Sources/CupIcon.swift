import AppKit

enum CupIcon {
    static func image(for mode: WakeMode, description: String) -> NSImage? {
        let symbolName = mode == .full ? "cup.and.saucer.fill" : "cup.and.saucer"
        let symbol = NSImage(systemSymbolName: symbolName, accessibilityDescription: description)
        let image = mode == .half ? symbol.map(addCoffee) : symbol
        image?.isTemplate = true
        image?.accessibilityDescription = description
        return image
    }

    private static func addCoffee(to cup: NSImage) -> NSImage {
        NSImage(size: cup.size, flipped: false) { rect in
            cup.draw(in: rect)
            let scale = rect.width
            let point = { (x: CGFloat, y: CGFloat) in
                NSPoint(x: rect.minX + x * scale, y: rect.minY + y * scale)
            }
            let coffee = NSBezierPath()
            coffee.move(to: point(0.245, 0.33))
            coffee.curve(to: point(0.425, 0.2125), controlPoint1: point(0.275, 0.2625), controlPoint2: point(0.35, 0.2125))
            coffee.line(to: point(0.55, 0.2125))
            coffee.curve(to: point(0.73, 0.33), controlPoint1: point(0.625, 0.2125), controlPoint2: point(0.70, 0.2625))
            coffee.close()
            NSColor.black.setFill()
            coffee.fill()
            return true
        }
    }
}
