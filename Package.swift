// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "Nitrakit",
    platforms: [.iOS(.v16), .macOS(.v13)],
    products: [
        .library(name: "Nitrakit", targets: ["Nitrakit"]),
        .library(name: "NitrakitUI", targets: ["NitrakitUI"]),
    ],
    targets: [
        .binaryTarget(name: "NitrakitFFI", url: "https://github.com/Nitrakit/nitrakit-swift/releases/download/0.2.1/NitrakitFFI.xcframework.zip", checksum: "520d5a2355a23546509d31f67097bf619104a575d61bd16938122880c866ff5e"),
        .target(name: "Nitrakit", dependencies: ["NitrakitFFI"]),
        .target(name: "NitrakitUI", dependencies: ["Nitrakit"]),
    ]
)
