// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "FishjamClient",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "FishjamClient", targets: ["FishjamClient"])
    ],
    dependencies: [
        // Same commit as git tag v124.0.2.4. v124.0.2-4 is the version Swift Package Manager can resolve.
        .package(url: "https://github.com/fishjam-cloud/webrtc", exact: "124.0.2-4")
    ],
    targets: [
        .target(
            name: "FishjamClient",
            dependencies: [
                .product(name: "WebRTC", package: "webrtc"),
                "FishjamCore",
                "FishjamIosLog"
            ],
            path: "FishjamClient",
            linkerSettings: [
                .linkedFramework("ReplayKit")
            ]
        ),
        .target(
            name: "FishjamIosLog",
            path: "FishjamIosLog",
            publicHeadersPath: "include",
            cSettings: [
                .headerSearchPath("include")
            ]
        ),
        .binaryTarget(
            name: "FishjamCore",
            url: "https://github.com/fishjam-cloud/fishjam-ios-client/releases/download/0.32.0/FishjamCore.xcframework.zip",
            checksum: "a7f68e179a0872d1e588d489528d39900a99ffd523f45141928a0a80b1da06f6"
        )
    ]
)
