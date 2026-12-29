// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "AdaptyAddonKit",
    platforms: [
        .iOS(.v15),
        .macOS(.v12),
        .visionOS(.v2),
    ],
    products: [
        .library(name: "AdaptyAddonKit", targets: ["AdaptyAddonKit"]),
    ],
    targets: [
        .target(
            name: "AdaptyAddonKit",
            path: "ios/Sources",
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),
    ]
)
