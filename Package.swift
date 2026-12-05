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
        .binaryTarget(name: "NitrakitFFI", url: "https://github.com/Nitrakit/nitrakit-swift/releases/download/0.2.2/NitrakitFFI.xcframework.zip", checksum: "ef1f401bf4532742dfb4a8a6447e9ff475823e8239994488f4e48bc4fb28854e"),
        .target(name: "Nitrakit", dependencies: ["NitrakitFFI"]),
        .target(name: "NitrakitUI", dependencies: ["Nitrakit"]),
    ]
)
