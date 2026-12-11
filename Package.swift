// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "RCTCordova",
    platforms: [.iOS("15.1")],
    products: [
        .library(name: "RCTCordova", targets: ["RCTCordova"])
    ],
    dependencies: [
        .package(name: "ReactNative", path: "../../../../xcframeworks"),
        .package(name: "React-GeneratedCode", path: "../../../ios")
    ],
    targets: [
        .target(
            name: "RCTCordova",
            dependencies: [
                .product(name: "ReactHeaders", package: "ReactNative"),
                .product(name: "ReactNativeHeaders", package: "ReactNative"),
                .product(name: "ReactNativeDependenciesHeaders", package: "ReactNative"),
                .product(name: "ReactAppHeaders", package: "React-GeneratedCode")
            ],
            path: "ios/RCTCordova",
            publicHeadersPath: ".",
            linkerSettings: [
                .linkedFramework("UIKit"),
                .linkedFramework("Foundation"),
            ]
        )
    ]
)
