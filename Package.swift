// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "DADGBrand",
    platforms: [.macOS(.v13), .iOS(.v16)],
    products: [
        .library(name: "DADGBrand", targets: ["DADGBrand"])
    ],
    targets: [
        .target(
            name: "DADGBrand",
            resources: [
                .copy("Resources/tokens.json"),
                .copy("Resources/catalog.json")
            ]
        ),
        .testTarget(
            name: "DADGBrandTests",
            dependencies: ["DADGBrand"]
        )
    ]
)
