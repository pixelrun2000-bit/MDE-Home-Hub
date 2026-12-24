# MDE Home Architecture

## Target architecture

- Mobile client: Flutter, Android first.
- API: NestJS modular monolith.
- Persistence: PostgreSQL via Prisma.
- Live events: WebSockets for client updates; MQTT for hub/device messaging.
- Broker: EMQX.
- Hub agent: Python on Linux mini-PC/Raspberry Pi class hardware.
- AI services: separate Python/FastAPI service, introduced only after core control and permissions are reliable.

## Core modules

1. Identity and access — users, homes, memberships, roles and sessions.
2. Home topology — homes, rooms and zones.
3. Device registry — vendor, model, protocol, capabilities, connection state and adapter.
4. Commands — validated desired-state requests, acknowledgements, timeout and failure state.
5. Automations — triggers, conditions, actions, schedules and execution history.
6. Scenes — named groups of device actions.
7. Hub management — pairing, health, local connectivity and secure enrollment.
8. Audit — security-sensitive actions and administrator changes.

## Device abstraction

A device is not assumed to support every action. Each registered device exposes a set of declared capabilities, such as:

- `switch`: on/off
- `dimmer`: brightness
- `color`: hue/saturation/temperature
- `climate`: target temperature and operating mode
- `sensor`: typed readings
- `media`: playback and volume
- `cover`: open/close/position

Adapters translate validated platform commands into vendor or protocol-specific operations. The API must reject unsupported capabilities.

## Connectivity model

Local hub and cloud API are separate execution paths. A home should retain supported local controls when the internet is unavailable. Cloud-dependent functions must clearly show degraded/offline status.

## Initial integration scope

Start with simulated devices and a protocol-neutral adapter interface. Add Wi-Fi/MQTT, IR, Zigbee, Matter and BLE adapters incrementally. Samsung Smart TV support is not considered implemented until a specific model and control path have been tested.

## Security baseline before real-device use

- Authentication and home-scoped authorization on every API route.
- Per-device and per-command capability validation.
- TLS for remote traffic and secure local pairing.
- Secrets stored outside source control.
- Audit trail for sensitive commands and access changes.
- Rate limiting, input validation, safe defaults and revocable hub credentials.
- No unauthenticated public control endpoints.
