// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "manifest",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Manifest", targets: ["Manifest"]),

        .library(name: "Manifest Foundation Integration", targets: ["Manifest Foundation Integration"]),
        .library(name: "Manifest Test Support", targets: ["Manifest Test Support"]),
    ],
    traits: [
        .trait(name: "Parser", description: "Absorbed Parser integration")
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ascii", branch: "main"),
        .package(url: "https://github.com/rule-codes/cursor", branch: "main"),
        .package(url: "https://github.com/rule-codes/parser", branch: "main"),
        .package(url: "https://github.com/rule-codes/path", branch: "main"),
    ],
    targets: [
        .target(
            name: "Manifest",
            dependencies: [
                .product(name: "ASCII", package: "ascii", condition: .when(traits: ["Parser"])),
                .product(name: "Cursor", package: "cursor", condition: .when(traits: ["Parser"])),
                .product(name: "Parser", package: "parser", condition: .when(traits: ["Parser"])),
                .product(name: "Path", package: "path"),
            ],
            path: "Sources/Manifest"
        ),

        .target(
            name: "Manifest Foundation Integration",
            dependencies: [
                .target(name: "Manifest")
            ],
            path: "Sources/Manifest Foundation Integration"
        ),
        .target(
            name: "Manifest Test Support",
            dependencies: [
                .target(name: "Manifest")
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Manifest Tests",
            dependencies: [
                .product(name: "Path", package: "path"),
                .target(name: "Manifest"),
                .target(name: "Manifest Test Support"),
            ],
            path: "Tests/Manifest Tests"
        ),
        .testTarget(
            name: "Absorbed swift-manifest-byte-parser Manifest Byte Parser Tests",
            dependencies: [.target(name: "Manifest")],
            path: "Tests/Absorbed/swift-manifest-byte-parser/Manifest Byte Parser Tests"
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
