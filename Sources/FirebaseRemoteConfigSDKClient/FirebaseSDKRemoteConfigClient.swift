//
//  FirebaseSDKRemoteConfigClient.swift
//  FirebaseRemoteConfigSDKClient
//

import Foundation
import FirebaseRemoteConfig
import FirebaseRemoteConfigProvider

/// A ``FirebaseRemoteConfigClient`` backed by the Firebase SDK's `RemoteConfig`.
public final class FirebaseSDKRemoteConfigClient: @unchecked Sendable, FirebaseRemoteConfigClient {
    public let providerName: String
    private let remoteConfig: RemoteConfig

    /// Creates a client for a `RemoteConfig` instance.
    /// - Parameters:
    ///   - remoteConfig: The Firebase `RemoteConfig` instance to bridge.
    ///   - providerName: A human-readable identifier for the provider built on this client.
    public init(remoteConfig: RemoteConfig, providerName: String = "FirebaseRemoteConfig") {
        self.remoteConfig = remoteConfig
        self.providerName = providerName
    }

    public func rawValue(forKey key: String) -> FirebaseRemoteConfigRawValue? {
        let rcValue = remoteConfig.configValue(forKey: key)
        guard rcValue.source != .static else {
            return nil
        }
        let remoteKeys = Set(remoteConfig.allKeys(from: .remote))
        let defaultKeys = Set(remoteConfig.allKeys(from: .default))
        guard remoteKeys.contains(key) || defaultKeys.contains(key) else {
            return nil
        }
        let mappedSource: FirebaseRemoteConfigValueSource
        switch rcValue.source {
        case .remote:
            mappedSource = .remote
        case .default:
            mappedSource = .default
        case .static:
            return nil
        @unknown default:
            return nil
        }
        return FirebaseRemoteConfigRawValue(
            stringValue: rcValue.stringValue,
            numberValue: rcValue.numberValue.doubleValue,
            dataValue: rcValue.dataValue,
            source: mappedSource
        )
    }

    public func rawSnapshot() -> [String: FirebaseRemoteConfigRawValue] {
        let remoteKeys = remoteConfig.allKeys(from: .remote)
        let defaultKeys = remoteConfig.allKeys(from: .default)
        let allKeys = Set(remoteKeys).union(defaultKeys)
        var result: [String: FirebaseRemoteConfigRawValue] = [:]
        result.reserveCapacity(allKeys.count)
        for key in allKeys {
            if let raw = rawValue(forKey: key) {
                result[key] = raw
            }
        }
        return result
    }

    public func fetchAndActivate() async throws {
        _ = try await remoteConfig.fetchAndActivate()
    }

    public func activate() async throws {
        _ = try await remoteConfig.activate()
    }

    public func updates() -> AsyncThrowingStream<FirebaseRemoteConfigUpdate, Error> {
        let box = SendableRemoteConfigBox(remoteConfig: self.remoteConfig)
        return AsyncThrowingStream { continuation in
            let task = Task {
                do {
                    for try await update in box.remoteConfig.configUpdates {
                        continuation.yield(FirebaseRemoteConfigUpdate(updatedKeys: update.updatedKeys))
                    }
                    continuation.finish()
                } catch {
                    if Task.isCancelled || error is CancellationError {
                        continuation.finish()
                    } else {
                        continuation.finish(throwing: error)
                    }
                }
            }

            continuation.onTermination = { @Sendable _ in
                task.cancel()
            }
        }
    }
}

private struct SendableRemoteConfigBox: @unchecked Sendable {
    let remoteConfig: RemoteConfig
}
