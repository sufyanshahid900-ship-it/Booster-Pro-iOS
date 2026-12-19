// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "MonoInternet",
    platforms: [
        .iOS(.v15),
        .macOS(.v14),
    ],
    products: [
        .library(name: "MonoInternet", targets: ["MonoInternet"]),
    ],
    targets: [
        .target(name: "MonoInternet"),
    ]
)
