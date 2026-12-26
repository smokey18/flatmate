import SwiftUI

struct NoteColors: Equatable {
    let paper: Color
    let ink: Color

    static let all = [
        NoteColors(paper: 0xFFE066, ink: 0x212529),
        NoteColors(paper: 0xFFC078, ink: 0x212529),
        NoteColors(paper: 0xFFA8A8, ink: 0x212529),
        NoteColors(paper: 0xFAA2C1, ink: 0x212529),
        NoteColors(paper: 0xE599F7, ink: 0x212529),
        NoteColors(paper: 0xD0BFFF, ink: 0x212529),
        NoteColors(paper: 0xBAC8FF, ink: 0x212529),
        NoteColors(paper: 0xA5D8FF, ink: 0x212529),
        NoteColors(paper: 0x99E9F2, ink: 0x212529),
        NoteColors(paper: 0x63E6BE, ink: 0x212529),
        NoteColors(paper: 0x8CE99A, ink: 0x212529),
        NoteColors(paper: 0xC0EB75, ink: 0x212529),
        NoteColors(paper: 0x1864AB, ink: 0xFFFFFF),
        NoteColors(paper: 0x364FC7, ink: 0xFFFFFF),
        NoteColors(paper: 0x5F3DC4, ink: 0xFFFFFF),
        NoteColors(paper: 0x862E9C, ink: 0xFFFFFF),
        NoteColors(paper: 0xA61E4D, ink: 0xFFFFFF),
    ]
}

extension NoteColors {
    init(paper: UInt32, ink: UInt32) {
        self.init(paper: Color(hex: paper), ink: Color(hex: ink))
    }
}

private extension Color {
    init(hex: UInt32) {
        self.init(
            red: Double(hex >> 16 & 0xFF) / 255, green: Double(hex >> 8 & 0xFF) / 255, blue: Double(hex & 0xFF) / 255
        )
    }
}

struct NoteLook {
    let colors: NoteColors
    let tilt: Double

    static func random(avoiding last: NoteColors?) -> NoteLook {
        NoteLook(colors: NoteColors.all.filter { $0 != last }.randomElement()!, tilt: .random(in: -4...4))
    }
}

struct NoteView: View {
    let text: String
    let look: NoteLook
    let peel: () -> Void
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var isStuck = false
    @State private var isHovered = false

    static let roomToCurl = 76.0

    var body: some View {
        Button(action: startPeeling) {
            StickyNote(text: text, colors: look.colors, fold: fold)
        }
        .buttonStyle(.plain)
        .help("Click to peel off")
        .accessibilityLabel(text)
        .accessibilityHint("Peels the note off")
        .onHover { hovering in withAnimation(.spring(duration: 0.25, bounce: 0.2)) { isHovered = hovering } }
        .rotationEffect(.degrees(isStuck || reduceMotion ? look.tilt : look.tilt - 7), anchor: .topLeading)
        .scaleEffect(isStuck || reduceMotion ? 1 : 1.05, anchor: .topLeading)
        .opacity(isStuck || !reduceMotion ? 1 : 0)
        .padding(Self.roomToCurl)
        .onAppear {
            withAnimation(reduceMotion ? .easeOut(duration: 0.2) : .spring(duration: 0.55, bounce: 0.2)) { isStuck = true }
        }
    }

    private var fold: Double {
        if !isStuck && !reduceMotion { return StickyNote.foldWhenGone }
        return isHovered && !reduceMotion ? 54 : 24
    }

    private func startPeeling() {
        guard isStuck else { return }
        let curl = Animation.timingCurve(0.77, 0, 0.175, 1, duration: 0.45)
        withAnimation(reduceMotion ? .easeOut(duration: 0.2) : curl) { isStuck = false } completion: { peel() }
    }
}

struct StickyNote: View, Animatable {
    let text: String
    let colors: NoteColors
    var fold = 24.0

    static let side = 236.0
    static let foldWhenGone = 330.0

    var animatableData: Double {
        get { fold }
        set { fold = newValue }
    }

    var body: some View {
        Text(text)
            .font(.custom("Bradley Hand", size: 25))
            .minimumScaleFactor(0.7)
            .multilineTextAlignment(.leading)
            .foregroundStyle(colors.ink)
            .shadow(color: colors.ink, radius: 0, x: 0.5)
            .padding(EdgeInsets(top: 28, leading: 18, bottom: 24, trailing: 14))
            .frame(width: Self.side, height: Self.side, alignment: .topLeading)
            .background(colors.paper)
            .overlay {
                LinearGradient(
                    stops: [.init(color: .black.opacity(0.07), location: 0), .init(color: .clear, location: 0.13)],
                    startPoint: .top, endPoint: .bottom
                )
            }
            .clipShape(PaperShape(fold: fold))
            .overlay { PaperShape(fold: fold).stroke(colors.ink.opacity(0.3), lineWidth: 1) }
            .overlay {
                CurlShape(fold: fold).fill(colors.paper).shadow(color: .black.opacity(0.3), radius: 5, x: -2, y: -1)
                CurlShape(fold: fold).fill(curlShade)
            }
            .compositingGroup()
            .shadow(color: .black.opacity(0.35), radius: 2, y: 1)
            .shadow(color: .black.opacity(0.4), radius: 14, y: 8)
            .opacity(min(max((Self.foldWhenGone - fold) / 110, 0), 1))
            .contentShape(Rectangle())
    }

    private var curlShade: LinearGradient {
        let crease = (Self.side - fold / 2) / Self.side
        let tip = (Self.side - fold) / Self.side
        return LinearGradient(
            stops: [
                .init(color: .black.opacity(0.10), location: 0),
                .init(color: .black.opacity(0.16), location: 0.5),
                .init(color: .white.opacity(0.25), location: 0.8),
                .init(color: .black.opacity(0.22), location: 1),
            ],
            startPoint: UnitPoint(x: tip, y: tip), endPoint: UnitPoint(x: crease, y: crease)
        )
    }
}

nonisolated struct PaperShape: Shape {
    let fold: Double

    func path(in rect: CGRect) -> Path {
        let side = rect.width
        let crease = 2 * side - max(fold, 0)
        let corners: [(Double, Double)] = fold <= side
            ? [(0, 0), (side, 0), (side, crease - side), (crease - side, side), (0, side)]
            : [(0, 0), (crease, 0), (0, crease)]
        return Path { $0.addLines(corners.map { CGPoint(x: $0.0, y: $0.1) }); $0.closeSubpath() }
    }
}

nonisolated struct CurlShape: Shape {
    let fold: Double

    func path(in rect: CGRect) -> Path {
        let side = rect.width
        let crease = 2 * side - max(fold, 0)
        let cutOff: [(Double, Double)] = fold <= side
            ? [(side, crease - side), (side, side), (crease - side, side)]
            : [(crease, 0), (side, 0), (side, side), (0, side), (0, crease)]
        return Path { $0.addLines(cutOff.map { CGPoint(x: crease - $0.1, y: crease - $0.0) }); $0.closeSubpath() }
    }
}
