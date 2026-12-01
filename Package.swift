// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorContentsquare",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorContentsquare",
            targets: ["ContentsquarePlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0"),
        .package(url: "https://github.com/ContentSquare/CS_iOS_SDK.git", exact: "4.52.4")
    ],
    targets: [
        .target(
            name: "ContentsquarePlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor"),
                .product(name: "ContentsquareModule", package: "CS_iOS_SDK")
            ],
            path: "ios/Sources/ContentsquarePlugin"),
        .testTarget(
            name: "ContentsquarePluginTests",
            dependencies: ["ContentsquarePlugin"],
            path: "ios/Tests/ContentsquarePluginTests")
    ]
)
