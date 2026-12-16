# Development Conventions

## Scope and workflow

- Progress through documented milestones after verifying the current milestone and creating a local Git checkpoint.
- Implement requirements, make routine technical decisions, refactor, run tests, build and deploy to available simulators, inspect screenshots, diagnose failures, and maintain documentation independently.
- Ask the owner about material ambiguity, major product or architectural decisions, new dependencies or expenses, system changes or elevated permissions, Apple credentials or signing, physical-device access, destructive operations, and blockers that remain after investigation.
- Before closing a milestone, check its acceptance criteria, run relevant tests, build, exercise available simulators, review security, reliability, and maintainability, and document verification and known limitations.
- Inspect existing files and Git state before editing.
- Keep changes small, independently testable, and native to Apple platforms.
- Do not claim builds, tests, simulator launches, or device runs that were not executed successfully.
- Do not add third-party dependencies without documenting their purpose and approval rationale.

## Architecture

- Keep presentation, domain rules, persistence, feed/networking, import, and playback separated.
- Put filtering and ordering in the domain layer so the UI and future playback queue share one implementation.
- Treat downloaded/local availability independently from playback status.
- Treat RSS refresh as a merge into a durable local library, never as destructive synchronization.
- Prefer direct implementations over speculative protocols or abstractions.

## Privacy and repository hygiene

- RSS URLs may contain credentials. Never log or commit private feed URLs.
- Never commit signing assets, provisioning profiles, downloaded audio, listening history, databases, or machine-specific Xcode state.
- Use synthetic RSS URLs and deterministic local fixtures in tests.
- Do not add analytics, telemetry, advertising, authentication, cloud sync, or AI features.

## Testing

- Keep deterministic unit tests independent of the network.
- Keep network-dependent integration tests separately identifiable and opt-in.
- Add regression coverage for parsing, merge/deduplication, filtering, ordering, and persistence as those features are introduced.

