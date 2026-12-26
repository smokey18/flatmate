import AppKit
import Testing
@testable import Flatmate

struct ShortcutTests {
    private func press(_ flags: NSEvent.ModifierFlags) throws -> NSEvent {
        try #require(NSEvent.keyEvent(
            with: .keyDown, location: .zero, modifierFlags: flags, timestamp: 0, windowNumber: 0, context: nil,
            characters: "n", charactersIgnoringModifiers: "n", isARepeat: false, keyCode: 45
        ))
    }

    @Test func `the usual shortcut reads as control shift N`() {
        #expect(Shortcut().label == "⌃⇧N")
    }

    @Test func `keys that would block normal typing are refused`() throws {
        #expect(try Shortcut(press([])) == nil)
        #expect(try Shortcut(press(.shift)) == nil)
        #expect(try Shortcut(press([.control, .shift])) == Shortcut())
    }
}
