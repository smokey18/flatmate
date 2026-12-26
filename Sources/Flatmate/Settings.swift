import Foundation
import os

let appName = Bundle.main.object(forInfoDictionaryKey: "CFBundleName") as? String ?? "Flatmate"
let log = Logger(subsystem: "io.kmbo.flatmate", category: "app")

enum Settings {
    static let usualNotesPerDay = 4
    static let notesRange = 1...20
    static let usualQuietFrom = 9 * 60
    static let usualQuietTo = 12 * 60

    static var notesPerDay: Int { UserDefaults.standard.integer(forKey: "notesPerDay") }

    static var diary: Diary {
        get {
            UserDefaults.standard.data(forKey: "diary").flatMap { try? JSONDecoder().decode(Diary.self, from: $0) } ?? Diary()
        }
        set { UserDefaults.standard.set(try? JSONEncoder().encode(newValue), forKey: "diary") }
    }

    static var shortcut: Shortcut {
        get {
            UserDefaults.standard.data(forKey: "shortcut").flatMap { try? JSONDecoder().decode(Shortcut.self, from: $0) } ?? Shortcut()
        }
        set { UserDefaults.standard.set(try? JSONEncoder().encode(newValue), forKey: "shortcut") }
    }

    static func isQuiet(_ now: Date) -> Bool {
        let saved = UserDefaults.standard
        return saved.bool(forKey: "quietHours")
            && isQuiet(minutes(now), from: saved.integer(forKey: "quietFrom"), to: saved.integer(forKey: "quietTo"))
    }

    static func isQuiet(_ minute: Int, from: Int, to: Int) -> Bool {
        from <= to ? (from..<to).contains(minute) : minute >= from || minute < to
    }

    static func minutes(_ time: Date) -> Int {
        let parts = Calendar.current.dateComponents([.hour, .minute], from: time)
        return parts.hour! * 60 + parts.minute!
    }

    static func registerDefaults() {
        UserDefaults.standard.register(defaults: [
            "notesPerDay": usualNotesPerDay, "quietFrom": usualQuietFrom, "quietTo": usualQuietTo,
        ])
    }
}
