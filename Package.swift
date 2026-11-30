// swift-tools-version: 5.9
// Host target Other Linker Flags: $(inherited) -ObjC
import PackageDescription

let merakLinkerSettings: [LinkerSetting] = [
    .linkedLibrary("z"),
    .linkedLibrary("sqlite3"),
    .linkedFramework("Accelerate"),
    .linkedFramework("AdSupport"),
    .linkedFramework("AppTrackingTransparency"),
    .linkedFramework("AudioToolbox"),
    .linkedFramework("AVFoundation"),
    .linkedFramework("CoreGraphics"),
    .linkedFramework("CoreLocation"),
    .linkedFramework("CoreMedia"),
    .linkedFramework("CoreMotion"),
    .linkedFramework("CoreTelephony"),
    .linkedFramework("Foundation"),
    .linkedFramework("ImageIO"),
    .linkedFramework("QuartzCore"),
    .linkedFramework("SafariServices"),
    .linkedFramework("Security"),
    .linkedFramework("StoreKit"),
    .linkedFramework("SystemConfiguration"),
    .linkedFramework("UIKit"),
    .linkedFramework("WebKit"),
]

let package = Package(
    name: "UBiXMerakSDK",
    platforms: [
        .iOS(.v12),
    ],
    products: [
        .library(
            name: "UBiXMerakSDK",
            targets: ["UBiXMerakLink", "UbiXAdSDK"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/ubixai/UBiXDaq.git",
            exact: "2.8.1"
        ),
    ],
    targets: [
        .target(
            name: "UBiXMerakLink",
            dependencies: [
                .product(name: "UBiXDaq", package: "UBiXDaq"),
                "UbiXAdSDK",
            ],
            path: "SPM/UBiXMerakLink",
            publicHeadersPath: "include",
            linkerSettings: merakLinkerSettings
        ),
        .binaryTarget(
            name: "UbiXAdSDK",
            path: "UbiXAdSDK.xcframework"
        ),
    ]
)
