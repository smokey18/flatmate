import Foundation

struct Diary: Codable, Equatable {
    var day = ""
    var notesToday = 0
    var lastNote: Date?
    var said: [String: Date] = [:]
    var usedLines: [String: [Int]] = [:]

    static let minutesBetweenNotes = 30.0
    static let lateNight = 1..<5

    static func day(of now: Date) -> String {
        let shifted = Calendar.current.date(byAdding: .hour, value: -lateNight.upperBound, to: now)!
        let parts = Calendar.current.dateComponents([.year, .month, .day], from: shifted)
        return "\(parts.year!)-\(parts.month!)-\(parts.day!)"
    }

    func canRepeat(_ complaint: Complaint, now: Date) -> Bool {
        guard let last = said[complaint.topic] else { return true }
        return now.timeIntervalSince(last) >= complaint.daysBeforeRepeating * 86400
    }

    func choose(from complaints: [Complaint], now: Date, limit: Int) -> Complaint? {
        guard day != Self.day(of: now) || notesToday < limit else { return nil }
        let isTooSoon = lastNote.map { now.timeIntervalSince($0) < Self.minutesBetweenNotes * 60 } ?? false
        return complaints.first { canRepeat($0, now: now) && (!isTooSoon || $0.canInterrupt) }
    }

    mutating func record(_ complaint: Complaint, now: Date) {
        let today = Self.day(of: now)
        if day != today {
            day = today
            notesToday = 0
        }
        notesToday += 1
        lastNote = now
        said[complaint.topic] = now
    }

    mutating func write(_ complaint: Complaint) -> String {
        let lines = complaint.lines
        var used = usedLines[complaint.joke] ?? []
        if used.count >= lines.count { used = used.suffix(lines.count > 1 ? 1 : 0) }
        let pick = lines.indices.filter { !used.contains($0) }.randomElement() ?? 0
        usedLines[complaint.joke] = used + [pick]
        return lines[pick]
    }
}

struct Visits {
    private var times: [String: [Date]] = [:]
    private var current: String?

    static let tooMany = 15

    mutating func opened(_ app: String, now: Date) -> Complaint? {
        guard app != current else { return nil }
        current = app
        let recent = (times[app] ?? []).filter { now.timeIntervalSince($0) < 3600 } + [now]
        times[app] = recent
        return recent.count >= Self.tooMany ? .reopened(app: app, times: recent.count) : nil
    }
}
