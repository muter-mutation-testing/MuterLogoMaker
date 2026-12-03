// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "MuterLogoMaker",
    platforms: [
        .macOS(.v14),
    ],
    products: [
        .executable(
            name: "MuterLogoMaker",
            targets: [
                "MuterLogoMaker",
            ]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/onevcat/Rainbow", exact: "4.2.2"),
        .package(url: "https://github.com/apple/swift-argument-parser", exact: "1.8.2"),
    ],
    targets: [
        .executableTarget(
            name: "MuterLogoMaker",
            dependencies: [
                "Rainbow",
                .product(name: "ArgumentParser", package: "swift-argument-parser"),
            ],
            resources: [
                .process("muter_logo.rtf"),
            ]
        ),
    ]
)
