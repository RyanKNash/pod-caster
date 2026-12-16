# Pod Player

Pod Player is a personal, local-first iOS library for podcasts and spoken audio. It is designed around durable catalogs, useful historical filtering, and deterministic chronological playback rather than recency.

The minimal SwiftUI app builds with Xcode 27.3. Milestone 0 launch verification is pending an iOS Simulator runtime. See [docs/environment.md](docs/environment.md).

## Intended stack

- Swift and SwiftUI
- SwiftData (minimum deployment target: iOS 17)
- AVFoundation, AVAudioSession, and MediaPlayer
- URLSession and XMLParser
- Keychain Services
- XCTest and/or Swift Testing

No third-party dependencies are planned for the initial milestones.

## Getting started

1. Open `PodPlayer.xcodeproj` in Xcode.
2. Install an iOS Simulator runtime and select an iPhone simulator.
3. Run the `PodPlayer` scheme. The Library screen should show an empty state.

Development proceeds through verified milestone checkpoints under the conventions in [AGENTS.md](AGENTS.md).

