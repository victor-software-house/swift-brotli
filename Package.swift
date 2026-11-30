// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "swift-brotli",
    products: [
        .library(name: "brotli", targets: ["brotli"]),
    ],
    targets: [
        // The upstream decoder sources, from the release the submodule pins. include/brotli links to the
        // submodule's public headers, and the module map in include/ exposes only brotli/decode.h.
        .target(
            name: "brotli",
            path: ".",
            exclude: ["brotli/c/common/dictionary.bin", "brotli/c/common/dictionary.bin.br"],
            sources: ["brotli/c/common", "brotli/c/dec"],
            publicHeadersPath: "include"
        ),
        .testTarget(name: "brotliTests", dependencies: ["brotli"]),
    ]
)
