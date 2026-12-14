// swift-tools-version: 5.10
import PackageDescription

// AppEngines — a thin wrapper that lets the universal app pull in the FLUX engine and the
// stable-diffusion.cpp engine (SDCppEngine, which runs the GGUF models such as Qwen-Image 2.1). The
// `flux2-diffusion-engine` facade and its flux-2-swift-mlx backend are now cross-platform, so
// `Flux2DiffusionEngine` is depended on for both iOS and macOS (on iPhone it loads the
// pre-quantized 4-bit Klein checkpoint via the two-phase pipeline). Z-Image is depended on directly
// by the app. See docs/BLUEPRINT.md ("FLUX on iOS").
//
// This wrapper still exists for graph hygiene: it keeps the engine dependencies in one place so the
// app target's dependency list stays simple.
let package = Package(
    name: "AppEngines",
    platforms: [.iOS(.v17), .macOS(.v14)],
    products: [.library(name: "AppEngines", targets: ["AppEngines"])],
    dependencies: [
        .package(
            url: "https://github.com/Cjh-y/flux2-diffusion-engine-wrapper",
            revision: "c448dcc5d18b2ec7d1f373ec39973d8341fe50c6"
        ),
        .package(path: "../SDCppEngine"),
    ],
    targets: [
        .target(
            name: "AppEngines",
            dependencies: [
                .product(name: "Flux2DiffusionEngine", package: "flux2-diffusion-engine-wrapper"),
                .product(name: "SDCppEngine", package: "SDCppEngine"),
            ]
        ),
    ]
)
