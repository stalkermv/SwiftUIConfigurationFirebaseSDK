//
//  FirebaseRemoteConfigSDKClientTests.swift
//  FirebaseRemoteConfigSDKClientTests
//

import Testing
import Configuration
import FirebaseRemoteConfig
import FirebaseRemoteConfigProvider
import FirebaseRemoteConfigSDKClient

@Suite("Firebase SDK client compile tests")
struct FirebaseRemoteConfigSDKClientTests {
    /// Non-invoked compile check for the public API. It never touches Firebase at runtime.
    private func externalConsumerCompilationCheck(remoteConfig: RemoteConfig) {
        let provider = FirebaseRemoteConfigProvider(
            remoteConfig: remoteConfig,
            providerName: "CustomRemoteConfig"
        )
        _ = provider.providerName
        let _: any ConfigProvider = provider

        let defaultProvider = FirebaseRemoteConfigProvider()
        _ = defaultProvider.providerName

        let client = FirebaseSDKRemoteConfigClient(remoteConfig: remoteConfig)
        let _: any FirebaseRemoteConfigClient = client
        let viaClient = FirebaseRemoteConfigProvider(client: client)
        _ = viaClient.providerName
    }

    @Test("Public types and signatures are accessible to external consumers")
    func publicSignaturesCompile() {
        let _: FirebaseSDKRemoteConfigClient.Type = FirebaseSDKRemoteConfigClient.self
        let _: (any FirebaseRemoteConfigClient)? = nil
        let _: (any ConfigProvider)? = nil
    }
}
