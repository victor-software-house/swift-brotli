# swift-brotli

The decoder of [Brotli](https://github.com/google/brotli) as a Swift package.

The repository contains no Brotli source.
`brotli/` is a git submodule pinned to an upstream release tag,
and the `brotli` library target compiles that release's `c/common` and `c/dec` sources.
`include/module.modulemap` exposes the decoder's public header, `brotli/decode.h`.
SwiftPM checks the submodule out with the package.

The encoder is not packaged: it needs a C++ file, and nothing here compresses with Brotli.

## Use

```swift
dependencies: [
    .package(url: "https://github.com/victor-software-house/swift-brotli.git", exact: "0.0.1"),
],
targets: [
    .target(name: "MyTarget", dependencies: [.product(name: "brotli", package: "swift-brotli")]),
]
```

Swift imports the C interface as `import brotli`: `BrotliDecoderDecompress` for a whole buffer, and `BrotliDecoderDecompressStream` for data that arrives in pieces.

## Versions

Each release of this package pins one Brotli release:

| Package | Brotli |
|:--|:--|
| 0.0.1 | v1.2.1 |

## Licence

Brotli is MIT; its licence is in the submodule, at `brotli/LICENSE`.
The packaging in this repository is MIT as well; see `LICENSE`.
