# Security Policy

## Reporting Security Issues

Please do not report security issues in public issues. Use
[GitHub Security Advisories](https://github.com/stalkermv/SwiftUIConfigurationFirebaseSDK/security/advisories/new) instead.
I usually respond within a few days.

## Scope

Firebase Remote Config is not a secret store: every parameter can be read by anyone who has the app.
The client never marks values as secret.

## Dependencies

This package builds on [firebase-ios-sdk](https://github.com/firebase/firebase-ios-sdk) and
SwiftUIConfigurationFirebase. Check their security policies too.
