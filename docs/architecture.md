# Architecture

## Initial direction

The app will use a feature-oriented SwiftUI target backed by small domain and infrastructure layers. SwiftData owns local persistence; URLSession and XMLParser handle RSS; AVFoundation-related code is deferred until Milestone 2.

```text
PodPlayer/
  App/                     App entry point and composition
  Domain/                  Entities, value types, filtering, ordering
  Persistence/             SwiftData models and repositories
  Feeds/                   RSS fetching, parsing, and merge policy
  Imports/                 Document picker and managed-file copying
  Features/
    Library/
    Episodes/
    AddContent/
    Settings/
  Resources/
PodPlayerTests/
  Fixtures/                Synthetic deterministic RSS fixtures
  Domain/
  Feeds/
  Persistence/
docs/
  decisions/
```

`PodPlayer.xcodeproj` builds the SwiftUI entry point and the Foundation-only query in `PodPlayer/Domain/EpisodeQuery.swift`. The remaining feature directories describe where code will go as it is introduced. See [status](status.md) for current verification.

## Boundaries

- **Presentation:** SwiftUI views and view state; no canonical filtering rules.
- **Domain:** content identity, playback state, reusable query/filter/order rules, and merge decisions.
- **Persistence:** SwiftData schema and storage adapters.
- **Networking/feed ingestion:** fetch and parse results without directly mutating UI state.
- **Import:** copy user-selected audio into app-managed storage and extract native metadata.
- **Playback:** future service boundary shared by remote and local items; not implemented in Milestone 0 or 1.

## Persistence and refresh direction

Episode content and playback progress will be separate concepts. Feed refresh will merge publisher metadata without deleting absent historical records or overwriting user-owned state. Preferred identity is feed scope plus GUID; fallback identity rules will be documented and tested during Milestone 1 before implementation.

## Deferred design

Playback rules, queue semantics, downloads, background playback, lock-screen controls, synchronization, directory search, OPML, and household sharing remain deferred to their roadmap milestones.

