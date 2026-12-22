// swift-tools-version:5.3

import PackageDescription

let package = Package(
    name: "TradPlusPangleAdapter",
    platforms: [
        .iOS(.v12),
    ],
    products: [
        .library(
            name: "TradPlusPangleAdapter",
            targets: ["TradPlusPangleAdapter"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM.git",
            .exact("15.20.1")
        ),
        .package(
            url: "https://github.com/bytedance/AdsGlobalPackage.git",
            .exact("8.4.0-release.9")
        ),
    ],
    targets: [
        .target(
            name: "TradPlusPangleAdapter",
            dependencies: [
                .target(name: "TPPangleAdapter"),
                .product(name: "TradPlusAdSDK", package: "TradPlusAdSDK-SPM"),
                .product(name: "AdsGlobalPackage", package: "AdsGlobalPackage"),
            ],
            path: ".",
            sources: ["Sources/TradPlusPangleAdapter/TradPlusPangleAdapter.swift"]
        ),
        .binaryTarget(
            name: "TPPangleAdapter",
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM-Pangle/releases/download/15.20.1/TPPangleAdapter-15.20.1.xcframework.zip",
            checksum: "0175d3381469be8026799ff58e7dcb83f097a898dfc42b574a98737a37a3a6ce"
        ),
    ]
)
