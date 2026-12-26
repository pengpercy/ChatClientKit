// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.
import PackageDescription

let package = Package(
    name: "ChatClientKit",
    defaultLocalization: "en",
    platforms: [
        .macOS(.v14),
        .iOS(.v17),
        .macCatalyst(.v17),
    ],
    products: [
        .library(name: "ChatClientKit", type: .dynamic, targets: ["ChatClientKit"]),
        .library(name: "ServerEvent", targets: ["ServerEvent"]),
    ],
    dependencies: [],
    targets: [
        .target(
            name: "ChatClientKit",
            dependencies: []
        ),
        .target(
            name: "ServerEvent",
            dependencies: ["ChatClientKit"]
        ),
        .testTarget(
            name: "ChatClientKitTests",
            dependencies: ["ChatClientKit", "ServerEvent"],
            resources: [
                .copy("Fixtures"),
            ]
        ),
        .testTarget(
            name: "ChatClientKitBinaryTests",
            dependencies: ["ChatClientKit", "ServerEvent"]
        ),
    ]
)
