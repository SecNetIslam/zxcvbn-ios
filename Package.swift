// swift-tools-version:5.5
import PackageDescription

let package = Package(
    name: "Zxcvbn",
    platforms: [
        .iOS(.v12)
    ],
    products: [
        .library(
            name: "Zxcvbn",
            targets: ["Zxcvbn"]
        )
    ],
    targets: [
        .target(
            name: "Zxcvbn",
            path: "Zxcvbn",
            exclude: [
                "Info.plist"
            ],
            resources: [
                .process("generated/adjacency_graphs.json"),
                .process("generated/frequency_lists.json")
            ],
            publicHeadersPath: "."
        )
    ]
)
