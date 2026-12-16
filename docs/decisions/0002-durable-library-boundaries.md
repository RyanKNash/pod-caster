# ADR 0002: Durable library with separated user state

- Status: Accepted as an architectural constraint
- Date: 2026-12-15

## Decision

Treat feed metadata, local media availability, and user playback progress as separate concerns. Refresh operations merge into the local catalog and do not delete episodes solely because a publisher no longer includes them in the feed.

Filtering and deterministic ordering will live in reusable domain logic shared by episode lists and the future queue.

## Consequences

- Feed refresh needs explicit identity, deduplication, and merge policies.
- User state and managed local files survive publisher metadata changes.
- Missing remote availability is represented independently from record existence.
- Milestone 1 tests must cover disappearing episodes and playback-state preservation.

## STATUS
Approved
