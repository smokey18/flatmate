import AppKit
import SwiftUI

final class NoteBoard {
    var onPeel: () -> Void = {}
    private var notes: [Int: NSPanel] = [:]
    private var lastColors: NoteColors?

    var isEmpty: Bool { notes.isEmpty }

    func clear() {
        notes.values.forEach { $0.close() }
        notes = [:]
    }

    func add(_ text: String) {
        guard let screen = NSScreen.main else { return }
        let slot = (0...notes.count).first { notes[$0] == nil }!
        let look = NoteLook.random(avoiding: lastColors)
        lastColors = look.colors
        let panel = NotePanel(
            contentRect: .zero, styleMask: [.borderless, .nonactivatingPanel], backing: .buffered, defer: false
        )
        let view = NoteHostingView(rootView: NoteView(text: text, look: look) { [weak self, weak panel] in
            guard let self, let panel, notes[slot] === panel else { return }
            panel.close()
            notes[slot] = nil
            onPeel()
        })
        let size = view.fittingSize
        let area = screen.visibleFrame
        let origin = NSPoint(
            x: area.maxX - size.width + NoteView.roomToCurl - 28 - (slot.isMultiple(of: 2) ? 0 : 60),
            y: area.maxY - size.height + NoteView.roomToCurl - 28 - Double(slot) * 90
        )
        panel.isReleasedWhenClosed = false
        panel.level = .floating
        panel.backgroundColor = .clear
        panel.isOpaque = false
        panel.hasShadow = false
        panel.hidesOnDeactivate = false
        panel.collectionBehavior = .canJoinAllSpaces
        panel.contentView = view
        panel.setFrame(NSRect(origin: origin, size: size), display: true)
        panel.orderFrontRegardless()
        notes[slot] = panel
    }
}

private final class NotePanel: NSPanel {
    override func constrainFrameRect(_ frameRect: NSRect, to screen: NSScreen?) -> NSRect { frameRect }
}

private final class NoteHostingView: NSHostingView<NoteView> {
    override func acceptsFirstMouse(for event: NSEvent?) -> Bool { true }
}
