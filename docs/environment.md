# Development Environment

Assessment performed on 2026-12-15. Commands were read-only; no licenses were accepted and no developer configuration was changed.

## Verified state

| Item | Result | Status |
| --- | --- | --- |
| macOS | 27.2.1 (build 26B131) | Available |
| Hardware | Apple M3 MacBook Air, arm64, 16 GB memory | Suitable |
| Xcode app | Not found in `/Applications` | **Missing/blocker** |
| Active developer directory | `/Library/Developer/CommandLineTools` | Command-line tools only |
| Command Line Tools | Package 26.6 | Available |
| Swift | Apple Swift 6.3.3, arm64 macOS target | Available for macOS only |
| Git | 2.54.0 | Available |
| iOS SDKs | Cannot query without Xcode | Blocked |
| Simulator runtimes/devices | `simctl` unavailable | Blocked |
| Physical iOS devices | `xctrace` unavailable | Blocked |

The installed Swift compiler does not by itself provide an iOS SDK, simulator, signing, or Xcode project build support. `xcodebuild` is present as a launcher but reports that the active developer directory is a Command Line Tools instance.

## Required manual setup

1. Install the current stable Xcode from the Mac App Store or Apple Developer Downloads. This is a large, system-level installation and must be performed or approved by the user.
2. Launch Xcode once. Review and accept Apple's license yourself, then allow Xcode to install required components.
3. In **Xcode > Settings > Platforms**, install at least one iOS Simulator runtime compatible with the chosen Xcode version.
4. Select Xcode's developer directory. Either choose it in **Xcode > Settings > Locations > Command Line Tools**, or explicitly approve running:

   ```sh
   sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
   ```

5. Re-run `xcodebuild -version`, `xcodebuild -showsdks`, `xcrun simctl list runtimes`, and `xcrun simctl list devices available`.

If Xcode is installed under another name or location, use that app's `Contents/Developer` path. Do not remove the standalone Command Line Tools.

## Signing and physical devices

Simulator builds do not require an Apple Developer account. For deployment to a physical iPhone:

1. Sign in under **Xcode > Settings > Accounts** with the intended Apple ID.
2. Connect the unlocked iPhone, choose **Trust** when prompted, and enable **Developer Mode** on the phone when iOS requests it (typically under **Settings > Privacy & Security**). Restart the phone if prompted.
3. In the app target's **Signing & Capabilities**, select the personal or paid development team and use a unique bundle identifier.
4. Let Xcode manage development certificates and provisioning unless a specific manual-signing need appears.
5. Select the device, build, and address any device/OS support warning reported by Xcode.

A free Personal Team is generally sufficient for personal on-device development but has provisioning limitations; a paid Apple Developer Program membership is only needed if those limitations or distribution requirements warrant it.

## Compatibility and deployment target

The proposed minimum deployment target is **iOS 17.0**, because SwiftData is an iOS 17 framework and is part of the required stack. This keeps the persistence approach native without compatibility shims. Before generating the project, confirm that both household devices run iOS 17 or later; otherwise revisit SwiftData or the device requirement.

Exact Xcode/iOS SDK compatibility cannot be confirmed until Xcode is installed and its version and installed SDKs can be queried. The selected Xcode must support the host macOS version, contain an iOS 17-or-newer SDK, and support the OS versions installed on any physical test devices.

## Milestone 0 blocker

Project creation, iOS compilation, simulator launch, and device discovery remain blocked by the missing full Xcode installation and simulator runtime. Resume Milestone 0 after completing the setup above.

