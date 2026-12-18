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
            url: "https://github.com/fishjam-cloud/ios-client/releases/download/0.31.1/FishjamCore.xcframework.zip",
            checksum: "83479a4c236baded805c2dba6f6326d45de7af5ca31489506c8dfb80bfd93859"
        )
    ]
)
