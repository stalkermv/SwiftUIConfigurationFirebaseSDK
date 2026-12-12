# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- A DocC catalog with an overview and a getting started article, and a CI job that builds it without warnings.
- `FirebaseSDKRemoteConfigClient`, a `FirebaseRemoteConfigClient` backed by the Firebase SDK's
  `RemoteConfig`.
- `FirebaseRemoteConfigProvider(remoteConfig:providerName:)`.
- Support for iOS 18, macOS 15, tvOS 18, watchOS 11 and visionOS 2.
