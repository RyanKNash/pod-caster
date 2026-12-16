# Development Environment

Assessment updated on 2026-12-15.

| Item | Result |
| --- | --- |
| Host | macOS 27.2.1 on an arm64 Apple M3 MacBook Air |
| Active Xcode | Xcode 27.3 (27C47) at `/Applications/Xcode.app` |
| SDKs | iOS and iOS Simulator 27.3 |
| Standalone Command Line Tools | Package 26.6 |
| Git | 2.54.0 |
| Simulator runtimes and devices | None listed by `simctl` |
| Physical iOS devices | None listed by `devicectl` |

The app targets iOS 17.0 and later for SwiftData. The generic simulator build succeeded using Xcode 27.3 and its iOS 27.3 SDK.

## Simulator setup

Install an iOS Simulator runtime in Xcode Settings under Components (called Platforms in some versions). Select or create an iPhone simulator, then run the `PodPlayer` scheme. Simulator launch remains unverified.

## Signing and physical devices

Simulator builds do not require an Apple Developer account. For deployment to a physical iPhone:

1. Sign in under **Xcode > Settings > Accounts** with the intended Apple ID.
2. Connect the unlocked iPhone, choose **Trust** when prompted, and enable **Developer Mode** on the phone when iOS requests it (typically under **Settings > Privacy & Security**). Restart the phone if prompted.
3. In the app target's **Signing & Capabilities**, select the personal or paid development team and use a unique bundle identifier.
4. Let Xcode manage development certificates and provisioning unless a specific manual-signing need appears.
5. Select the device, build, and address any device/OS support warning reported by Xcode.

A free Personal Team is generally sufficient for personal on-device development but has provisioning limitations; a paid Apple Developer Program membership is only needed if those limitations or distribution requirements warrant it.

