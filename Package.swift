// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "SwiftUIConfigurationFirebaseSDK",
    platforms: [
        .iOS(.v18),
        .macOS(.v15),
        .tvOS(.v18),
        .watchOS(.v11),
        .visionOS(.v2),
    ],
    products: [
        .library(
            name: "FirebaseRemoteConfigSDKClient",
            targets: ["FirebaseRemoteConfigSDKClient"]
        ),
    ],
    dependencies: [
        // Follows main until SwiftUIConfigurationFirebase 0.1.0 is tagged.
        .package(url: "https://github.com/stalkermv/SwiftUIConfigurationFirebase.git", branch: "main"),
        .package(url: "https://github.com/apple/swift-configuration.git", from: "1.2.1"),
        .package(url: "https://github.com/firebase/firebase-ios-sdk", from: "12.17.0"),
        // Documentation generation
        .package(url: "https://github.com/apple/swift-docc-plugin", from: "1.4.0"),
    ],
    targets: [
        .target(
            name: "FirebaseRemoteConfigSDKClient",
            dependencies: [
                .product(name: "FirebaseRemoteConfigProvider", package: "SwiftUIConfigurationFirebase"),
                .product(name: "FirebaseRemoteConfig", package: "firebase-ios-sdk"),
            ]
        ),
        .testTarget(
            name: "FirebaseRemoteConfigSDKClientTests",
            dependencies: [
                "FirebaseRemoteConfigSDKClient",
                .product(name: "FirebaseRemoteConfigProvider", package: "SwiftUIConfigurationFirebase"),
                .product(name: "Configuration", package: "swift-configuration"),
            ]
        ),
    ]
)
