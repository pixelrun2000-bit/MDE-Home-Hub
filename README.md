# MDE Home

MDE Home is a cross-vendor smart-home platform, starting with an extensible local-first MVP for Android.

## Repository layout

- `apps/mobile` — Flutter mobile application (feature-first).
- `services/api` — NestJS API and Prisma data layer.
- `services/hub-agent` — local hub agent foundation (Python).
- `packages/device-contracts` — shared device capability and command contracts.
- `infra` — local development services and deployment notes.
- `docs` — architecture, security, setup and integration decisions.

## Product principles

1. Local-first operation for core home controls.
2. Vendor-neutral device abstraction; integrations are adapters.
3. Explicit capability reporting: never claim an integration works until tested on real hardware.
4. Cloud connectivity is optional for local core functionality.
5. Sensitive actions require authorization and auditable confirmation.

## Status

Initial repository foundation. Device integrations, authentication, cloud deployment and production security are not yet implemented or verified.

## Getting started

See [Development Setup](docs/DEVELOPMENT.md) and [Architecture](docs/ARCHITECTURE.md).

## Security

Never commit real credentials, API keys, database passwords, signing keys, or private certificates. Use local `.env` files excluded by git.
