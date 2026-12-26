import AppKit

final class Flatmate {
    private var diary = Settings.diary
    private var visits = Visits()
    private var desktopFiles = 0
    private var ignoredSeconds = 0.0
    private var timesIgnored = 0
    private let board = NoteBoard()
    private let appNapBlocker = ProcessInfo.processInfo.beginActivity(
        options: .userInitiatedAllowingIdleSystemSleep, reason: "App Nap would delay the notes"
    )

    private static let secondsBetweenChecks = 30.0
    private static let secondsBeforeSulking = 20.0 * 60

    func start() {
        board.onPeel = { [weak self] in self?.noticePeel() }
        consider([.hello])
        Task { [weak self] in
            let switches = NSWorkspace.shared.notificationCenter
                .notifications(named: NSWorkspace.didActivateApplicationNotification)
                .map { _ in }
            for await _ in switches { self?.noticeApp() }
        }
        Task { [weak self] in
            while !Task.isCancelled {
                try? await Task.sleep(for: .seconds(Self.secondsBetweenChecks))
                await self?.check()
            }
        }
    }

    func speakNow() {
        let complaint = (complaints(now: Date()) + [.nothing]).randomElement()!
        board.clear()
        noticePeel()
        post(complaint)
    }

    private func noticeApp() {
        guard let app = Mac.frontApp, let complaint = visits.opened(app, now: Date()), board.isEmpty else { return }
        consider([complaint])
    }

    private func check() async {
        desktopFiles = await Mac.desktopFileCount()
        guard Mac.isSomeoneHere else { return }
        guard !board.isEmpty else {
            consider([.hello] + complaints(now: Date()))
            return
        }

        ignoredSeconds += Self.secondsBetweenChecks
        if let percent = Mac.unpluggedBattery, percent <= 10 { consider([.battery(percent: percent)]) }
        guard ignoredSeconds >= Self.secondsBeforeSulking, timesIgnored < Complaint.maxIgnored else { return }
        if consider([.ignored(times: timesIgnored + 1)]) { timesIgnored += 1 }
    }

    private func complaints(now: Date) -> [Complaint] {
        var found: [Complaint] = []
        if let percent = Mac.unpluggedBattery, percent <= 10 { found.append(.battery(percent: percent)) }
        if Diary.lateNight.contains(Calendar.current.component(.hour, from: now)) {
            found.append(.lateNight(time: now.formatted(date: .omitted, time: .shortened)))
        }
        if desktopFiles >= 25 { found.append(.desktop(files: desktopFiles)) }
        let days = Mac.daysSinceRestart(now: now)
        if days >= 7 { found.append(.uptime(days: days)) }
        return found
    }

    @discardableResult
    private func consider(_ complaints: [Complaint]) -> Bool {
        let now = Date()
        guard !Settings.isQuiet(now), !Mac.isInVideoOrCall,
              let complaint = diary.choose(from: complaints, now: now, limit: Settings.notesPerDay)
        else { return false }
        diary.record(complaint, now: now)
        post(complaint)
        return true
    }

    private func post(_ complaint: Complaint) {
        board.add(diary.write(complaint))
        ignoredSeconds = 0
        Settings.diary = diary
    }

    private func noticePeel() {
        ignoredSeconds = 0
        timesIgnored = 0
    }
}
