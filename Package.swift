// swift-tools-version: 6.2
import PackageDescription

let settings: [SwiftSetting] = [
    .defaultIsolation(MainActor.self),
    .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
    .enableUpcomingFeature("InferIsolatedConformances"),
]

let package = Package(
    name: "Flatmate",
    platforms: [.macOS(.v14)],
    targets: [
        .executableTarget(name: "Flatmate", swiftSettings: settings),
        .testTarget(name: "FlatmateTests", dependencies: ["Flatmate"], swiftSettings: settings),
    ]
)
