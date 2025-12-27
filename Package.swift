// swift-tools-version:5.3
import PackageDescription

let package = Package(
    name: "TreeSitterFountain",
    platforms: [.macOS(.v10_13), .iOS(.v11)],
    products: [
        .library(name: "TreeSitterFountain", targets: ["TreeSitterFountain"]),
    ],
    dependencies: [],
    targets: [
        .target(name: "TreeSitterFountain",
                path: ".",
                exclude: [
                    "binding.gyp",
                    "grammar.js",
                    "LICENSE",
                    "package.json",
                    "package-lock.json",
                    "README.md",
                    "src/grammar.json",
                    "src/binding.cc",
                ],
                sources: [
                    "src/parser.c",
                ],
                publicHeadersPath: "bindings/swift",
                cSettings: [.headerSearchPath("src")])
    ]
)
