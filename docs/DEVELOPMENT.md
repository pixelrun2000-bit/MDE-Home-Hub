# Development Setup

## Requirements

- Flutter stable and Android SDK for the mobile app.
- Node.js LTS and npm for the API.
- PostgreSQL 16+ for local development.
- Python 3.11+ for the hub-agent foundation.

## Mobile app

The Flutter project will live in `apps/mobile`. From that directory:

```bash
flutter pub get
flutter analyze
flutter test
flutter build apk --debug
```

## API

The NestJS service will live in `services/api`.

1. Copy `.env.example` to `.env`.
2. Create a PostgreSQL database named `mde_home`.
3. Set `DATABASE_URL` to the actual local connection string.
4. Install and generate Prisma client:

```bash
npm install
npx prisma generate
npx prisma migrate dev
npm run start:dev
```

Do not copy placeholder credentials from the example file into a real environment.

## Local PostgreSQL on Windows

The PostgreSQL Windows service may be running while the database or role still needs to be created. Use pgAdmin or `psql` to create a database and verify login. The common local port is 5432, but confirm the port in PostgreSQL configuration.

## Current limitations

The repository foundation is not a production-ready home-control system. Do not connect security-critical devices or expose the API to the public internet until authentication, authorization, pairing, transport security and real-device integration tests are complete.
