# MDE Home — Local-First Integration Architecture

Status: Approved architecture baseline
Date: 2026-12-24

## Product decisions

- Existing third-party hubs are the primary device bridge; MDE will not require proprietary hardware.
- Local-first operation is the default. Cloud services are optional and are not in the command path for local control.
- Remote access supports both user-managed VPN (WireGuard-compatible network) and an optional MDE encrypted relay.
- Target protocols: Wi-Fi, Bluetooth LE, Matter, Zigbee, and Z-Wave.

## System boundaries

1. Flutter mobile app: UI, home selection, hub onboarding, device controls, automation editor.
2. Local integration gateway: initially Home Assistant. It owns protocol drivers, pairing, device discovery and local execution.
3. MDE API (NestJS): account, household membership, invitations, subscription and optional relay coordination. It must not proxy local device commands by default.
4. Optional relay: outbound hub/gateway connection to a relay service; end-to-end authenticated encrypted sessions. Never expose raw hub tokens to the relay.
5. Persistence: gateway is the source of truth for live device state and local automations. MDE backend stores account metadata and explicitly synchronized metadata only.

## First integration: Home Assistant

Use Home Assistant as the first supported existing hub because it provides local REST and WebSocket APIs and can bridge multiple device protocols.

- REST: one-shot health checks, initial state snapshot and service calls.
- WebSocket: persistent state updates, event subscriptions and reconnect handling.
- Authentication: user-authorized Home Assistant credential; store secrets in Android Keystore/iOS Keychain via a secure-storage package. Never commit tokens or send them to analytics.
- Local discovery: mDNS/zeroconf is a convenience, not a guarantee. Also allow manual URL/IP entry and validate reachability.
- Remote URL: user-configured VPN hostname or relay session; never assume a local hostname resolves off-LAN.

Official references:
- https://developers.home-assistant.io/docs/api/rest/
- https://developers.home-assistant.io/docs/api/websocket/

## Canonical device model

Every integration maps devices into a provider-neutral model:
- id (stable integration-qualified identifier)
- integrationId, hubId, nativeId
- name, manufacturer, model, roomId
- protocol, connectionState, lastSeen
- capabilities (switch, light, brightness, color, climate, cover, sensor, lock, etc.)
- state and supportedCommands

Commands must be capability-checked. Never show a control that the integration does not support. Report command accepted separately from confirmed device state.

## Connection strategy

Resolve a hub connection in this order:
1. Local endpoint when the phone is on the same LAN.
2. User-configured VPN endpoint.
3. Optional MDE relay session.

Do not silently fall back to cloud. Show the active route and a clear offline/error state. Different Wi-Fi networks cannot directly reach each other's private IP addresses without VPN, relay, or another routed network path.

## Security requirements

- HTTPS/WSS for remote paths; local HTTP is permitted only for explicitly trusted LAN connections and must be clearly identified.
- Encrypt credentials at rest using platform secure storage.
- Pairing requires explicit user confirmation and proof of hub ownership.
- Do not expose hub access tokens to MDE relay or logs.
- Apply per-household authorization and device-command audit events.
- Rate-limit pairing and remote session creation.
- Provide revoke/disconnect controls.

## Delivery phases

### Phase 0 — Stabilize current app
- Remove the assumption that Railway simulation is the production device source.
- Keep simulation clearly labeled as demo data.
- Add connection diagnostics and deterministic tests.

### Phase 1 — Home Assistant local integration
- Add hub connection settings (URL + token) with secure storage.
- Implement health check and initial entity snapshot.
- Map supported entities/capabilities into the canonical device model.
- Implement switch/light service calls with confirmed state refresh.
- Add WebSocket subscription and reconnect policy.

### Phase 2 — Discovery and device management
- Add mDNS discovery where available plus manual endpoint entry.
- Add hub pairing, rooms, entity filtering and device details.
- Show unsupported entities without unsafe generic controls.

### Phase 3 — Protocol coverage through hubs
- Validate Matter, Zigbee, Z-Wave and BLE support through Home Assistant integrations and compatible coordinators/controllers.
- Maintain a compatibility matrix; protocol support depends on the actual hub, radio hardware, firmware and integration.

### Phase 4 — Local automations
- Store and execute automations on the local hub.
- MDE app edits and monitors rules; loss of phone/internet must not stop existing local automations.

### Phase 5 — Remote access
- VPN route first (user-managed).
- Optional relay second, using outbound hub connection and end-to-end encrypted sessions.
- Add route selection, session expiry, revocation and reconnect tests.

### Phase 6 — Production readiness
- Multi-hub, offline, network-switch, token-expiry and permission tests.
- Security review, accessibility, localization, performance and release pipeline.

## Acceptance tests

- Local control works with internet disconnected.
- App reconnects and refreshes state after Wi-Fi changes.
- Same hub is reachable through configured VPN from a different network.
- Relay is optional and can be disabled without breaking local control.
- Invalid/expired credentials are reported clearly and can be replaced.
- Device commands are only available when the mapped capability supports them.
- Local automations continue running when the mobile app is closed.
