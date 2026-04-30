// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "RealityKitContent",
    platforms: [
        .visionOS(.v1)
    ],
    products: [
        .library(
            name: "RealityKitContent",
            targets: ["RealityKitContent"]
        ),
    ],
    dependencies: [],
    targets: [
        .target(
            name: "RealityKitContent",
            path: "Sources/RealityKitContent",
            resources: [
                .process("RealityKitContent.rkassets")
            ]
        )
    ]
)
