import AppKit
import SwiftUI

@main final class App: NSObject, NSApplicationDelegate, NSMenuDelegate {
    private lazy var flatmate = Flatmate()
    private var statusItem: NSStatusItem!
    private var settingsWindow: NSWindow?
    private var noteItem: NSMenuItem!

    static func main() {
        let delegate = App()
        NSApplication.shared.delegate = delegate
        Settings.registerDefaults()
        withExtendedLifetime(delegate) { NSApplication.shared.run() }
    }

    func applicationDidFinishLaunching(_ notification: Notification) {
        NSApp.mainMenu = mainMenu()
        let menu = NSMenu()
        noteItem = add("Leave me a note", #selector(speakNow), to: menu)
        menu.delegate = self
        menu.addItem(.separator())
        add("Settings…", #selector(openSettings), to: menu)
        add("Quit \(appName)", #selector(quit), to: menu)
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.squareLength)
        statusItem.button?.image = .sideEye
        statusItem.menu = menu
        flatmate.start()
        Hotkey.start { [weak self] in self?.speakNow() }
    }

    func menuNeedsUpdate(_ menu: NSMenu) {
        noteItem.keyEquivalent = Settings.shortcut.key
        noteItem.keyEquivalentModifierMask = Settings.shortcut.flags
    }

    func applicationShouldHandleReopen(_ sender: NSApplication, hasVisibleWindows: Bool) -> Bool {
        openSettings()
        return false
    }

    private func mainMenu() -> NSMenu {
        let appMenu = NSMenu()
        appMenu.addItem(withTitle: "Close Window", action: #selector(NSWindow.performClose), keyEquivalent: "w")
        add("Quit \(appName)", #selector(quit), to: appMenu).keyEquivalent = "q"
        let appItem = NSMenuItem()
        appItem.submenu = appMenu
        let main = NSMenu()
        main.addItem(appItem)
        return main
    }

    @discardableResult
    private func add(_ title: String, _ action: Selector, to menu: NSMenu) -> NSMenuItem {
        let item = menu.addItem(withTitle: title, action: action, keyEquivalent: "")
        item.target = self
        return item
    }

    @objc private func speakNow() { flatmate.speakNow() }

    @objc private func openSettings() {
        let window = settingsWindow ?? makeSettingsWindow()
        settingsWindow = window
        if !window.isVisible { window.center() }
        NSApp.activate(ignoringOtherApps: true)
        window.makeKeyAndOrderFront(nil)
        window.orderFrontRegardless()
        window.makeFirstResponder(nil)
    }

    private func makeSettingsWindow() -> NSWindow {
        let window = SettingsWindow(contentViewController: NSHostingController(rootView: SettingsView()))
        window.title = "\(appName) Settings"
        window.styleMask = [.titled, .closable]
        window.isReleasedWhenClosed = false
        return window
    }

    @objc private func quit() { NSApp.terminate(nil) }
}
