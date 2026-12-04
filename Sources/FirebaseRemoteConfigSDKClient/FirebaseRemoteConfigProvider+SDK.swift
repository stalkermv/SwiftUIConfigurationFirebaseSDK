//
//  FirebaseRemoteConfigProvider+SDK.swift
//  FirebaseRemoteConfigSDKClient
//

import FirebaseRemoteConfig
import FirebaseRemoteConfigProvider

extension FirebaseRemoteConfigProvider {
    /// Creates a provider that reads from a Firebase SDK `RemoteConfig` instance.
    /// - Parameters:
    ///   - remoteConfig: The `RemoteConfig` instance to bridge. Defaults to the shared singleton.
    ///   - providerName: A human-readable identifier for this provider. Defaults to "FirebaseRemoteConfig".
    public convenience init(
        remoteConfig: RemoteConfig = .remoteConfig(),
        providerName: String = "FirebaseRemoteConfig"
    ) {
        self.init(
            client: FirebaseSDKRemoteConfigClient(
                remoteConfig: remoteConfig,
                providerName: providerName
            ),
            providerName: providerName
        )
    }
}
