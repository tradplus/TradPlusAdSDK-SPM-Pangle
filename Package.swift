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
            .exact("15.17.0")
        ),
        .package(
            url: "https://github.com/bytedance/AdsGlobalPackage.git",
            .exact("8.3.0-release.8")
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
            url: "https://github.com/tradplus/TradPlusAdSDK-SPM-Pangle/releases/download/15.17.0/TPPangleAdapter-15.17.0.xcframework.zip",
            checksum: "54ed9be5e5f5628778df227a27a7d456014b8d4a8848e955bcbc819e76b1fe16"
        ),
    ]
)
