import AppKit
import IOKit.ps
import IOKit.pwr_mgt

enum Mac {
    static var frontApp: String? {
        guard let app = NSWorkspace.shared.frontmostApplication, let id = app.bundleIdentifier,
              !["com.apple.finder", "com.apple.loginwindow", "com.apple.ScreenSaver.Engine", Bundle.main.bundleIdentifier].contains(id)
        else { return nil }
        return app.localizedName
    }

    static var isSomeoneHere: Bool {
        let app = NSWorkspace.shared.frontmostApplication?.bundleIdentifier ?? ""
        guard !["com.apple.loginwindow", "com.apple.ScreenSaver.Engine"].contains(app) else { return false }
        let anyInput = CGEventType(rawValue: ~0)!
        return CGEventSource.secondsSinceLastEventType(.combinedSessionState, eventType: anyInput) < 300
    }

    static var isInVideoOrCall: Bool {
        var status: Unmanaged<CFDictionary>?
        IOPMCopyAssertionsStatus(&status)
        let held = status?.takeRetainedValue() as? [String: Int]
        return (held?["PreventUserIdleDisplaySleep"] ?? 0) > 0
    }

    static var unpluggedBattery: Int? {
        guard let info = IOPSCopyPowerSourcesInfo()?.takeRetainedValue(),
              let sources = IOPSCopyPowerSourcesList(info)?.takeRetainedValue() as? [CFTypeRef]
        else { return nil }
        let battery = sources
            .compactMap { IOPSGetPowerSourceDescription(info, $0)?.takeUnretainedValue() as? [String: Any] }
            .first { $0[kIOPSTypeKey] as? String == kIOPSInternalBatteryType }
        guard battery?[kIOPSPowerSourceStateKey] as? String == kIOPSBatteryPowerValue else { return nil }
        return battery?[kIOPSCurrentCapacityKey] as? Int
    }

    static func daysSinceRestart(now: Date) -> Int {
        var started = timeval()
        var size = MemoryLayout<timeval>.size
        guard sysctlbyname("kern.boottime", &started, &size, nil, 0) == 0 else { return 0 }
        return Int((now.timeIntervalSince1970 - Double(started.tv_sec)) / 86400)
    }

    @concurrent nonisolated static func desktopFileCount() async -> Int {
        let files = try? FileManager.default.contentsOfDirectory(
            at: .desktopDirectory, includingPropertiesForKeys: nil, options: .skipsHiddenFiles
        )
        return files?.count ?? 0
    }
}
