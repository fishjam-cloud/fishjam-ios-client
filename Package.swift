// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "FishjamClient",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "FishjamClient", targets: ["FishjamClient"])
    ],
    dependencies: [
        // Tag v124.0.2.4. SPM cannot use that four-part tag as a version, so this is the tag's commit.
        .package(
            url: "https://github.com/fishjam-cloud/webrtc",
            revision: "60a24e02ee64a5ef465fc3b6017e633140473a8d"
        )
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
            url: "https://github.com/fishjam-cloud/ios-client/releases/download/0.31.0/FishjamCore.xcframework.zip",
            checksum: "163890ce93a07500ff1aac3bc395ef75a52de372ba2d7aa28174199e7485a9b7"
        )
    ]
)
