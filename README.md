# FirebaseRemoteConfigSDKClient

`FirebaseRemoteConfigSDKClient` connects [SwiftUIConfigurationFirebase](https://github.com/stalkermv/SwiftUIConfigurationFirebase) to the Firebase SDK. It provides a `FirebaseRemoteConfigClient` that wraps `RemoteConfig` from [`firebase-ios-sdk`](https://github.com/firebase/firebase-ios-sdk) (12.17.0 or newer).

If you build Firebase yourself and do not want `firebase-ios-sdk` as a dependency, skip this package. Use `SwiftUIConfigurationFirebase` alone and write the client yourself. The glue code is in that package's README.

---

## Installation

The package has no tagged release yet, so depend on the `main` branch in your `Package.swift`:

```swift
// swift-tools-version: 6.2
dependencies: [
    .package(url: "https://github.com/stalkermv/SwiftUIConfigurationFirebase.git", branch: "main"),
    .package(url: "https://github.com/stalkermv/SwiftUIConfigurationFirebaseSDK.git", branch: "main"),
],
targets: [
    .target(
        name: "MyApp",
        dependencies: [
            .product(name: "FirebaseRemoteConfigProvider", package: "SwiftUIConfigurationFirebase"),
            .product(name: "FirebaseRemoteConfigSDKClient", package: "SwiftUIConfigurationFirebaseSDK"),
        ]
    )
]
```

The provider depends only on Apple's [swift-configuration](https://github.com/apple/swift-configuration), so it works with any `ConfigReader`. Add [SwiftUIConfiguration](https://github.com/stalkermv/SwiftUIConfiguration) if you want to read the values in SwiftUI views with `@Configuration`.

---

## Usage

Firebase initialization and Remote Config settings stay in your app. Configure `FirebaseApp`, defaults and fetch intervals first, then create the provider:

```swift
import Configuration
import FirebaseCore
import FirebaseRemoteConfig
import FirebaseRemoteConfigProvider
import FirebaseRemoteConfigSDKClient

FirebaseApp.configure()

let remoteConfig = RemoteConfig.remoteConfig()
let settings = RemoteConfigSettings()
settings.minimumFetchInterval = 3600
remoteConfig.configSettings = settings
remoteConfig.setDefaults([
    "feature.newCheckout.enabled": "true" as NSString,
])

let provider = FirebaseRemoteConfigProvider(remoteConfig: remoteConfig)
let reader = ConfigReader(providers: [provider])
```

This package adds one initializer to `FirebaseRemoteConfigProvider`, `init(remoteConfig:providerName:)`. It is a shortcut for:

```swift
FirebaseRemoteConfigProvider(
    client: FirebaseSDKRemoteConfigClient(remoteConfig: remoteConfig)
)
```

## What the client does

- Reads values with `configValue(forKey:)` and skips keys that only exist as static defaults.
- Reports whether a value came from the backend or from the in-app defaults.
- Calls `fetchAndActivate()` and `activate()` on the `RemoteConfig` instance.
- Feeds real-time updates from `RemoteConfig.configUpdates`. This needs the Firebase Remote Config Realtime API to be enabled in your Google Cloud project.

For value encodings, error cases and the security boundary, see the README of `SwiftUIConfigurationFirebase`.

## Requirements

- Swift 6.2 or newer (Xcode 26.2 or newer)
- iOS 18, macOS 15, tvOS 18, watchOS 11, visionOS 2
- [firebase-ios-sdk](https://github.com/firebase/firebase-ios-sdk) 12.17.0 or newer

## License

MIT. See [LICENSE](LICENSE).
