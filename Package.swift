// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "Studio9Intro",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "Studio9Intro", targets: ["Studio9Intro"])
    ],
    targets: [
        .target(
            name: "Studio9Intro",
            resources: [.process("Resources")]
        ),
        .testTarget(
            name: "Studio9IntroTests",
            dependencies: ["Studio9Intro"]
        )
    ]
)
