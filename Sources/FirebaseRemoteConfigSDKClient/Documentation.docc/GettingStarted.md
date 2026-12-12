# Getting started

Connect a Firebase `RemoteConfig` instance to a configuration reader.

## Add the packages

The packages have no tagged release yet, so depend on the `main` branch:

```swift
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

## Create the provider

Configure `FirebaseApp`, the defaults and the fetch interval first, then create the provider:

```swift
FirebaseApp.configure()

let remoteConfig = RemoteConfig.remoteConfig()
let settings = RemoteConfigSettings()
settings.minimumFetchInterval = 3600
remoteConfig.configSettings = settings
remoteConfig.setDefaults(["feature.newCheckout.enabled": "true" as NSString])

let provider = FirebaseRemoteConfigProvider(remoteConfig: remoteConfig)
```

This package adds one initializer to `FirebaseRemoteConfigProvider`, `init(remoteConfig:providerName:)`. It is a shortcut for passing a ``FirebaseSDKRemoteConfigClient`` as the client.

## What the client does

- Reads values with `configValue(forKey:)` and skips keys that only exist as static defaults.
- Reports whether a value came from the backend or from the in-app defaults.
- Calls `fetchAndActivate()` and `activate()` on the `RemoteConfig` instance.
- Feeds real-time updates from `RemoteConfig.configUpdates`. This needs the Firebase Remote Config Realtime API to be enabled in your Google Cloud project.

For value encodings, error cases and the security boundary, see the documentation of `SwiftUIConfigurationFirebase`.
