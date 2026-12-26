import Foundation
import Testing
@testable import Flatmate

struct DiaryTests {
    private let noon = Calendar.current.date(from: DateComponents(year: 2026, month: 12, day: 26, hour: 12))!
    private let mess = Complaint.desktop(files: 40)
    private let lowBattery = Complaint.battery(percent: 5)

    private func after(_ hours: Double) -> Date { noon.addingTimeInterval(hours * 3600) }

    @Test func `says hello only once`() {
        var diary = Diary()
        diary.record(.hello, now: noon)
        #expect(diary.choose(from: [.hello], now: after(24 * 365), limit: 4) == nil)
    }

    @Test func `waits between notes, unless the battery is dying`() {
        var diary = Diary()
        diary.record(.hello, now: noon)
        #expect(diary.choose(from: [mess], now: after(0.4), limit: 4) == nil)
        #expect(diary.choose(from: [mess, lowBattery], now: after(0.4), limit: 4) == lowBattery)
        #expect(diary.choose(from: [mess], now: after(0.5), limit: 4) == mess)
    }

    @Test func `stops at the daily limit and starts again the next day`() {
        var diary = Diary()
        diary.record(.hello, now: noon)
        diary.record(lowBattery, now: noon)
        #expect(diary.choose(from: [mess], now: after(2), limit: 2) == nil)
        #expect(diary.choose(from: [mess], now: after(24), limit: 2) == mess)
    }

    @Test func `the same mess is not mentioned again for three days`() {
        var diary = Diary()
        diary.record(mess, now: noon)
        #expect(diary.choose(from: [mess], now: after(71), limit: 4) == nil)
        #expect(diary.choose(from: [mess], now: after(72), limit: 4) == mess)
    }

    @Test func `a late night counts as the day before`() {
        #expect(Diary.day(of: after(16)) == Diary.day(of: noon))
        #expect(Diary.day(of: after(17)) != Diary.day(of: noon))
    }

    @Test func `uses every line before repeating one`() {
        var diary = Diary()
        let written = mess.lines.map { _ in diary.write(mess) }
        #expect(Set(written) == Set(mess.lines))
        #expect(diary.write(mess) != written.last)
    }

    @Test func `a single line can be written again`() {
        var diary = Diary()
        #expect(diary.write(.hello) == diary.write(.hello))
    }

    @Test func `complains on the fifteenth visit in an hour`() {
        var visits = Visits()
        var complaints: [Complaint?] = []
        for visit in 0..<15 {
            let now = after(Double(visit) / 60)
            complaints.append(visits.opened("Slack", now: now))
            _ = visits.opened("Notes \(visit)", now: now)
        }
        #expect(complaints.dropLast().allSatisfy { $0 == nil })
        #expect(complaints.last == .reopened(app: "Slack", times: 15))
    }

    @Test func `staying in an app or coming back hours later is fine`() {
        var visits = Visits()
        for visit in 0..<40 { #expect(visits.opened("Slack", now: after(Double(visit) / 60)) == nil) }
        for visit in 0..<40 {
            #expect(visits.opened("Mail", now: after(Double(visit))) == nil)
            _ = visits.opened("Slack", now: after(Double(visit)))
        }
    }

    @Test(arguments: [(600, 540, 720, true), (720, 540, 720, false), (30, 1320, 480, true), (720, 1320, 480, false), (600, 600, 600, false)])
    func `quiet hours can cross midnight`(minute: Int, from: Int, to: Int, isQuiet: Bool) {
        #expect(Settings.isQuiet(minute, from: from, to: to) == isQuiet)
    }
}
