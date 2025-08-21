// swift-tools-version:5.7
import PackageDescription

let package = Package(
    name: "MathEditor",
    defaultLocalization: "en",
    platforms: [
        .iOS(.v11)
    ],
    products: [
        .library(name: "MathEditor", targets: ["MathEditor", "MathEditorSupport"]) 
    ],
    dependencies: [
        .package(url: "https://github.com/classkick/iosMathTools", from: "0.9.7")
    ],
    targets: [
        .target(
            name: "MathEditor",
            dependencies: [
                .productItem(
                    name: "iosMath",
                    package: "iosMathTools",
                    moduleAliases: .none,
                    condition: .none),
            ],
            path: "mathEditor",
            publicHeadersPath: "include",
            cSettings: [
                .define("SWIFT_PACKAGE"),
                .headerSearchPath("include"),
                .headerSearchPath("editor"),
                .headerSearchPath("internal"),
                .headerSearchPath("keyboard")
            ],
            linkerSettings: [ .linkedFramework("UIKit") ]
        ),
        .target(
            name: "MathEditorSupport",
            dependencies: [],
            path: "spm",
            resources: [ .process("MathKeyboardResources") ]
        )
    ]
)

 
