import ServiceManagement
import SwiftUI

struct SettingsView: View {
    @AppStorage("notesPerDay") private var notesPerDay = Settings.usualNotesPerDay
    @AppStorage("quietHours") private var quietHours = false
    @AppStorage("quietFrom") private var quietFrom = Settings.usualQuietFrom
    @AppStorage("quietTo") private var quietTo = Settings.usualQuietTo
    @State private var opensAtLogin = SMAppService.mainApp.status == .enabled
    @State private var loginProblem = ""

    var body: some View {
        Form {
            Section {
                Toggle("Open at login", isOn: Binding(get: { opensAtLogin }, set: setLogin))
                if !loginProblem.isEmpty { Text(loginProblem).foregroundStyle(.red) }
                ShortcutRecorder()
            }
            Section {
                LabeledContent("Most notes a day") {
                    TextField("Most notes a day", value: limitedNotes, format: .number, prompt: Text("e.g., 4"))
                        .labelsHidden()
                        .textFieldStyle(.roundedBorder)
                        .frame(width: 60)
                    Stepper("Most notes a day", value: limitedNotes, in: Settings.notesRange).labelsHidden()
                }
                Toggle("Quiet hours", isOn: $quietHours)
                if quietHours {
                    DatePicker("From", selection: time($quietFrom), displayedComponents: .hourAndMinute)
                    DatePicker("To", selection: time($quietTo), displayedComponents: .hourAndMinute)
                }
            } footer: {
                Text("Pick 1 to \(Settings.notesRange.upperBound) notes. They wait while you're on a call or watching a video.")
                    .multilineTextAlignment(.leading)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .formStyle(.grouped)
        .frame(width: 400)
        .fixedSize()
    }

    private var limitedNotes: Binding<Int> {
        Binding { notesPerDay } set: {
            notesPerDay = min(max($0, Settings.notesRange.lowerBound), Settings.notesRange.upperBound)
        }
    }

    private func time(_ minutes: Binding<Int>) -> Binding<Date> {
        Binding {
            Calendar.current.date(
                bySettingHour: minutes.wrappedValue / 60, minute: minutes.wrappedValue % 60, second: 0, of: Date()
            ) ?? Date()
        } set: {
            minutes.wrappedValue = Settings.minutes($0)
        }
    }

    private func setLogin(_ on: Bool) {
        loginProblem = ""
        do {
            if on { try SMAppService.mainApp.register() } else { try SMAppService.mainApp.unregister() }
        } catch {
            log.error("Could not change the login item: \(error)")
            loginProblem = "Move \(appName) to your Applications folder, then try again."
        }
        let status = SMAppService.mainApp.status
        opensAtLogin = status == .enabled
        if on && status == .requiresApproval {
            loginProblem = "Turn on \(appName) in System Settings, under Login Items."
        }
    }
}
