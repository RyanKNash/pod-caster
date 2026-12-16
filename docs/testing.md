# Testing Strategy

## Milestone 0

The generic iOS Simulator build passed with Xcode 27.3. Simulator install, launch, and visual inspection of the Library empty state passed on iOS 27.3. Milestone 0 had no automated test target.

## Unit tests

Use deterministic, synthetic local fixtures for RSS parsing and refresh behavior. Coverage introduced with Milestone 1 should include standard and incomplete feeds, malformed XML, invalid dates, duplicate and missing GUIDs, disappearing feed items, preserved playback status, combined filters and ordering, missing sort metadata, and persistence across app restarts.

Network integration tests must be separate and opt-in. They must not contain real private feed URLs or depend on private services for ordinary test runs.

## Higher-level verification

- Launch with a fresh and an existing SwiftData store.
- Verify offline library access with locally managed audio.
- Verify imported files remain available after the external original is removed.
- In later milestones, test multi-hour audio, interruptions, route changes, backgrounding, and device lock on physical hardware.

Tests should assert deterministic tie-breaking whenever primary sort metadata is absent or equal.

