// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

// LAME's C sources are shared with the CMake builds (Android, Linux, Windows)
// and live in `src/lame` at the root of this repository. Swift Package Manager
// cannot reference sources outside the package root, so
// `Sources/flutter_lame/lame` is a symlink to that directory: every `*.c` file
// in this target is a thin forwarder that includes the real translation unit
// through it. The header search paths and defines below mirror
// HEADER_SEARCH_PATHS and GCC_PREPROCESSOR_DEFINITIONS in the podspec, so the
// CocoaPods and Swift Package Manager builds stay identical.
let package = Package(
    name: "flutter_lame",
    platforms: [
        .macOS("10.14")
    ],
    products: [
        // Linked dynamically so the LAME symbols stay exported and can be
        // resolved at runtime with `DynamicLibrary.process()`.
        .library(name: "flutter-lame", type: .dynamic, targets: ["flutter_lame"])
    ],
    dependencies: [],
    targets: [
        .target(
            name: "flutter_lame",
            dependencies: [],
            exclude: [
                // Reached through the forwarders and the header search paths
                // below, never compiled directly from here.
                "lame"
            ],
            cSettings: [
                .headerSearchPath("lame/include"),
                .headerSearchPath("lame"),
                .headerSearchPath("lame/libmp3lame"),
                .headerSearchPath("lame/mpglib"),
                .define("HAVE_STDINT_H"),
                .define("HAVE_MPGLIB"),
                .define("DECODE_ON_THE_FLY"),
                .define("USE_FAST_LOG"),
                .define("TAKEHIRO_IEEE754_HACK"),
                .define("STDC_HEADERS"),
                .define("ieee754_float32_t", to: "float")
            ]
        )
    ]
)