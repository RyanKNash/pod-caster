# Cross-device Handoff

## Repository checkpoint

- Branch is `main`. Assessment baseline is `5a04333` (query). Prior checkpoints are `c137c28` (simulator launch) and `a182993` (autonomy policy).
- The assessment fetched `origin`, which pointed at `1b56998` on `origin/main`. At that point local `main` was ahead three commits with no remote-only commits. Find the assessment commit with `git log -1 -- docs/handoff.md`.
- Origin is `https://github.com/RyanKNash/pod-caster.git`. Review and transfer the local commits via Git before expecting them on the other machine. This assessment did not push.
- Pre-existing uncommitted edits to `PodPlayer.xcodeproj/project.pbxproj` and both ADRs were preserved outside the assessment commit. They are only available on this machine until separately reviewed and committed.

## Completed and verified

Reviewed Git state and history, app and domain Swift sources, standalone checks, project settings, and documentation. Updated agent workflow, platform setup, status, and priorities. The assessment changed documentation only. On macOS, fetch, plist validation, standalone query checks, and generic simulator compilation passed. The build included the existing project edits and emitted destination and legacy headermap warnings. The earlier empty-state launch is historical; this assessment did not rerun it. Windows execution, a physical device, and an iOS 17 runtime remain unverified.

## Next assignment

Inspect Git state and this handoff, fetch, compare local and remote history, then branch from the intended checkpoint. Ensure the receiving machine can see the checkpoint before it starts dependent work. The first Milestone 1 task is to strengthen query tests and settle episode identity and merge behavior. Both are suitable for Windows. Follow with SwiftData persistence tests and an end-to-end RSS ingest slice on macOS. See [known issues](known-issues.md) for priorities and platform limitations.

## Commands

```sh
git status --short --branch
git remote -v
git fetch origin
git branch -avv
git log --oneline --graph --decorate --all -12
plutil -lint PodPlayer.xcodeproj/project.pbxproj
swiftc -module-cache-path /private/tmp/pod-player-query-module-cache PodPlayer/Domain/EpisodeQuery.swift PodPlayerTests/Domain/EpisodeQueryChecks.swift -o /private/tmp/pod-player-assessment
/private/tmp/pod-player-assessment
xcodebuild -project PodPlayer.xcodeproj -scheme PodPlayer -destination 'generic/platform=iOS Simulator' -derivedDataPath /private/tmp/pod-player-m0-derived CODE_SIGNING_ALLOWED=NO build -quiet
```

On macOS, for launch verification, select an available device with `xcrun simctl list devices available`, substitute its identifier for `DEVICE_ID`, and inspect the screenshot after launch.

```sh
xcrun simctl bootstatus DEVICE_ID -b
xcrun simctl install DEVICE_ID /private/tmp/pod-player-m0-derived/Build/Products/Debug-iphonesimulator/PodPlayer.app
xcrun simctl launch DEVICE_ID com.podplayer.personal
xcrun simctl io DEVICE_ID screenshot /private/tmp/pod-player-library.png
```

See [Windows setup](environment/windows.md) for the equivalent standalone query check. Keep native-platform results separate from Windows checks.
