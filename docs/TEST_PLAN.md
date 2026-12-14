# Phase 0 Test Plan

## Static checks
- python3 -m json.tool config/config.json
- bash -n tests/smoke-check.sh
- git diff --check

## Database checks
1. Copy .env.example to .env and set non-default local passwords.
2. Run docker compose up -d db and wait for healthy status.
3. Connect to 127.0.0.1:3307 with local credentials.
4. Verify accounts, characters, audit_logs and the account foreign key.
5. Do not insert real player information.

## open.mp runtime checks
1. Install official open.mp server and compiler for the selected OS.
2. Ensure open.mp Pawn include is available.
3. Compile gamemodes/aether.pwn to gamemodes/aether.amx.
4. Copy config/config.json to server root and AMX into gamemodes/.
5. Start omp-server locally.
6. Confirm the Phase 0 console banner and connect separately from PC and Android clients.
7. Record client version, OS, errors, and screenshots.

## Acceptance criteria
- Config parses as JSON; SQL initializes a clean local database.
- Gamemode compiles against selected compiler/include; local server loads aether.
- No secrets are committed; Android and PC smoke results are recorded separately.

## Not yet accepted
Account login, Pawn database calls, production deployment, public announcement, and custom Indonesia map.
