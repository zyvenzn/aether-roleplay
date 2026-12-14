# AETHER ROLEPLAY — Phase 0

Foundation scaffold for an Indonesian modern roleplay server using open.mp and Pawn.

## Scope
- Development scaffold only; no public deployment or production credentials.
- Minimal gamemode boot, open.mp configuration, MariaDB schema, and local test workflow.
- Custom Indonesian map assets are not included in Phase 0.

## Quick start in Codespaces
1. Open this repository in GitHub Codespaces.
2. Copy `.env.example` to `.env` and change local passwords.
3. Start local MariaDB: `docker compose up -d db`.
4. Install the official open.mp server package and Pawn compiler for the Codespaces OS.
5. Compile `gamemodes/aether.pwn`, place the AMX and config in the server directory, then run `omp-server`.

Codespaces is for development/testing, not a permanent 24/7 game host. Database binding is localhost-only.

## Current status
- [x] Phase 0 repository scaffold, config, minimal Pawn gamemode, SQL schema, local MariaDB, static checks.
- [ ] Pawn-MySQL runtime integration and account system (Phase 1).
- [ ] Android/PC client compatibility acceptance test.
- [ ] Indonesian custom map (later phase).

Never commit `.env`, player data dumps, RCON secrets, or production credentials.
