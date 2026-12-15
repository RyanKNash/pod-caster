# Testing Strategy

## Milestone 0

Validate the generated project with an actual simulator build and launch once Xcode is installed. No successful iOS build or launch is currently claimed.

## Unit tests

Use deterministic, synthetic local fixtures for RSS parsing and refresh behavior. Coverage introduced with Milestone 1 should include standard and incomplete feeds, malformed XML, invalid dates, duplicate and missing GUIDs, disappearing feed items, preserved playback status, combined filters and ordering, missing sort metadata, and persistence across app restarts.

Network integration tests must be separate and opt-in. They must not contain real private feed URLs or depend on private services for ordinary test runs.

## Higher-level verification

- Launch with a fresh and an existing SwiftData store.
- Verify offline library access with locally managed audio.
- Verify imported files remain available after the external original is removed.
- In later milestones, test multi-hour audio, interruptions, route changes, backgrounding, and device lock on physical hardware.

Tests should assert deterministic tie-breaking whenever primary sort metadata is absent or equal.

