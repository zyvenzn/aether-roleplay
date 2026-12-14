# AETHER ROLEPLAY Architecture — Phase 0

## Runtime boundary
- Client: SA-MP-compatible Android/PC clients.
- Multiplayer runtime: open.mp server.
- Gamemode: Pawn (gamemodes/aether.pwn).
- Persistence: MariaDB, local development container in Phase 0.
- Custom Indonesia map assets are a separate pipeline; no copyrighted map pack is bundled.

## Trust model
The server is authoritative for money, inventory, jobs, ownership, permissions, and character state. Clients send intent; the server validates and applies state changes. Future transfers and inventory writes must be transactional.

## Planned module boundaries
- core: lifecycle, player session, database lifecycle.
- systems/account: registration, authentication, session policy.
- systems/character: creation and persistence.
- systems/economy: cash, bank, ledger, transfers.
- systems/inventory, jobs, vehicles, factions, properties.
- interfaces: mobile-first dialogs and textdraws.
- admin: role-based commands and audit logs.

## Android + PC compatibility
Use stock dialog/textdraw primitives and command alternatives for essential actions. Avoid keyboard-only gameplay dependencies. Test actual Android clients because mobile forks differ in support and rendering.

## Map pipeline
Phase 0 uses a temporary vanilla San Andreas spawn only to prove boot. Custom Indonesian map assets will be versioned separately with attribution/licensing records.
