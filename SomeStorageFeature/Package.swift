// swift-tools-version: 6.1
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "SomeStorageFeature",
    platforms: [
            .iOS(.v17),
            .macOS(.v15)
            ],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "SomeStorageFeature",
            targets: ["SomeStorageFeature"]),
    ],
    dependencies: [
        .package(path: "../Core"),
        .package(path: "../CoreUI")
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "SomeStorageFeature",
            dependencies: ["Core", "CoreUI"],
        ),
        .testTarget(
            name: "SomeStorageFeatureTests",
            dependencies: ["SomeStorageFeature"]
        ),
    ]
)
