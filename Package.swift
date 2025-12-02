// swift-tools-version: 6.1
import PackageDescription

let package = Package(
    name: "NetworkingLayerDemo",
    platforms: [
        .iOS(.v15),
        .macOS(.v12)
    ],
    products: [
        .library(
            name: "NetworkingLayerDemo",
            targets: ["NetworkingLayerDemo"]
        ),
    ],
    targets: [
        .target(
            name: "NetworkingLayerDemo"
        ),
        .testTarget(
            name: "NetworkingLayerDemoTests",
            dependencies: ["NetworkingLayerDemo"]
        ),
    ]
)
