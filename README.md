# Pod Player

Pod Player is a personal, local-first iOS library for podcasts and spoken audio. It is designed around durable catalogs, useful historical filtering, and deterministic chronological playback rather than recency.

Milestone 0 is complete. The minimal SwiftUI app built with Xcode 27.3 and displayed the Library empty state on an iPhone 18 Pro simulator running iOS 27.3. Milestone 1 is in progress.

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

For cross-device work, start with [current status](docs/status.md) and the [handoff](docs/handoff.md). Setup is documented for [macOS](docs/environment/macos.md) and [Windows](docs/environment/windows.md).

