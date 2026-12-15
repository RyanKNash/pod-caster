# ADR 0001: Native Apple stack and iOS 17 minimum

- Status: Proposed pending device check and project generation
- Date: 2026-12-15

## Decision

Build a native SwiftUI application using SwiftData with a minimum deployment target of iOS 17.0. Use Apple frameworks and Swift Package Manager; add no third-party packages initially.

## Rationale

SwiftData is required by the project brief and first became available in iOS 17. Choosing iOS 17 avoids maintaining a second persistence implementation and supports a direct local-first architecture. Native frameworks cover the planned feed, import, persistence, and playback capabilities.

## Consequences

- Both intended devices must support and run iOS 17 or later.
- Full Xcode with an iOS 17-or-newer SDK is required.
- If an intended device cannot run iOS 17, this decision must be revisited before scaffolding rather than silently substituting a persistence stack.

