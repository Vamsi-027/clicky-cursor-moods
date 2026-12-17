// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "ClickyCursorMoods",
    platforms: [.macOS(.v14)],
    products: [
        .library(name: "ClickyCursorMoods", targets: ["ClickyCursorMoods"])
    ],
    targets: [
        .target(name: "ClickyCursorMoods"),
        .testTarget(name: "ClickyCursorMoodsTests", dependencies: ["ClickyCursorMoods"])
    ]
)
