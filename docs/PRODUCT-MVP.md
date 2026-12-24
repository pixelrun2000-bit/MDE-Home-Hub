# MDE Home MVP

## MVP objective

A user can create a home, organize rooms, register simulated devices, view device capabilities and control supported simulated states from an Android app. The architecture prepares for local-hub integrations without falsely claiming hardware compatibility.

## Initial device categories

- Lights
- Smart plugs
- Sensors
- Air conditioners (adapter-dependent)
- TVs (adapter/model-dependent)
- Curtains (adapter-dependent)

## Milestone sequence

1. Repository and build foundation.
2. Flutter app shell, navigation, design system and local demo data.
3. API, PostgreSQL schema, authentication and home-scoped authorization.
4. Device registry and capability-aware simulated commands.
5. Hub enrollment and local messaging.
6. First real-device adapter, tested against exact hardware.
7. Automations, scenes and AI assistant with permission boundaries.

## Acceptance criteria for a real integration

- Exact manufacturer/model and firmware recorded.
- Pairing and reconnect behavior tested.
- Supported capabilities mapped and verified.
- Command acknowledgement, timeout and offline behavior tested.
- No unsupported controls displayed as functional.
