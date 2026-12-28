// swift-tools-version:6.2
import Foundation
import PackageDescription

let packageRoot = URL(fileURLWithPath: #filePath).deletingLastPathComponent()
let localFrameworkPath = "EdFramework.xcframework"
let localFrameworkAbsolutePath = packageRoot.appendingPathComponent(localFrameworkPath).path

// Updated automatically by onde-ed's release-sdk-swift workflow.
let releaseFrameworkURL =
    "https://github.com/edagents/ed/releases/download/v1.9.0/EdFramework.xcframework.zip"
let releaseFrameworkChecksum =
    "7e6d320a17a27c1a0655449d9a521a375cde49019c813b0c6118236697dbfed5"

let edFrameworkTarget: Target
if FileManager.default.fileExists(atPath: localFrameworkAbsolutePath) {
    edFrameworkTarget = .binaryTarget(
        name: "EdFramework",
        path: localFrameworkPath
    )
} else {
    edFrameworkTarget = .binaryTarget(
        name: "EdFramework",
        url: releaseFrameworkURL,
        checksum: releaseFrameworkChecksum
    )
}

let package = Package(
    name: "Ed",
    platforms: [
        .iOS(.v16),
        .macOS(.v14),
        .tvOS(.v16),
        .visionOS(.v1),
    ],
    products: [
        .library(name: "Ed", targets: ["Ed"]),
    ],
    targets: [
        edFrameworkTarget,
        .target(
            name: "Ed",
            dependencies: [.target(name: "EdFramework")],
            path: "Sources/Ed",
            resources: [.process("PrivacyInfo.xcprivacy")],
            linkerSettings: [
                .linkedFramework("CoreFoundation"),
                .linkedFramework("Foundation"),
                .linkedFramework("IOKit", .when(platforms: [.macOS])),
                .linkedFramework("Metal"),
                .linkedFramework("Security"),
                .linkedFramework("SystemConfiguration"),
                .linkedLibrary("c++"),
                .linkedLibrary("iconv"),
                .linkedLibrary("resolv"),
                .linkedLibrary("z"),
            ]
        ),
        .testTarget(
            name: "EdTests",
            dependencies: ["Ed"],
            path: "Tests/EdTests"
        ),
    ],
    // UniFFI 0.31's generated async callback shim predates Swift 6's region
    // isolation checks. The hand-written Ed API remains concurrency-safe; the
    // generated bridge compiles in Swift 5 language mode until UniFFI updates.
    swiftLanguageModes: [.v5]
)
