# ``FirebaseRemoteConfigSDKClient``

A Remote Config client for SwiftUIConfigurationFirebase that is backed by the Firebase SDK.

## Overview

``FirebaseSDKRemoteConfigClient`` wraps `RemoteConfig` from `firebase-ios-sdk` 12.17.0 or newer and plugs into `FirebaseRemoteConfigProvider`. Firebase initialization and Remote Config settings stay in your app.

If you build Firebase yourself and do not want `firebase-ios-sdk` as a dependency, skip this package, use `SwiftUIConfigurationFirebase` alone and write the client yourself.

```swift
import Configuration
import FirebaseCore
import FirebaseRemoteConfig
import FirebaseRemoteConfigProvider
import FirebaseRemoteConfigSDKClient

FirebaseApp.configure()

let provider = FirebaseRemoteConfigProvider(remoteConfig: RemoteConfig.remoteConfig())
let reader = ConfigReader(providers: [provider])
```

## Topics

### Essentials

- <doc:GettingStarted>

### The client

- ``FirebaseSDKRemoteConfigClient``
