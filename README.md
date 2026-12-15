# Pod Player

Pod Player is a personal, local-first iOS library for podcasts and spoken audio. It is designed around durable catalogs, useful historical filtering, and deterministic chronological playback rather than recency.

The project is currently at the **Milestone 0 environment checkpoint**. The repository documentation and conventions are initialized, but the iOS project has not been generated because full Xcode and an iOS Simulator runtime are not yet available on the development machine. See [docs/environment.md](docs/environment.md).

## Intended stack

- Swift and SwiftUI
- SwiftData (minimum deployment target: iOS 17)
- AVFoundation, AVAudioSession, and MediaPlayer
- URLSession and XMLParser
- Keychain Services
- XCTest and/or Swift Testing

No third-party dependencies are planned for the initial milestones.

## Getting started

1. Complete the manual setup in [docs/environment.md](docs/environment.md).
2. Re-run the Milestone 0 checks.
3. Create the Xcode project using the layout in [docs/architecture.md](docs/architecture.md).
4. Build and run the app in an installed iOS Simulator.

Milestone 1 must not begin until Milestone 0 has been reviewed and explicitly approved.

