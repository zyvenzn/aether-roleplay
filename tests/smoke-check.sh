#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
echo "[1/3] Validate open.mp JSON config"
python3 -m json.tool config/config.json >/dev/null
echo "[2/3] Validate SQL migration is present"
test -s database/migrations/001_initial_schema.sql
grep -q "CREATE TABLE IF NOT EXISTS accounts" database/migrations/001_initial_schema.sql
grep -q "CREATE TABLE IF NOT EXISTS characters" database/migrations/001_initial_schema.sql
grep -q "CREATE TABLE IF NOT EXISTS audit_logs" database/migrations/001_initial_schema.sql
echo "[3/3] Validate gamemode entry points"
grep -q "public OnGameModeInit" gamemodes/aether.pwn
grep -q "public OnPlayerConnect" gamemodes/aether.pwn
echo "AETHER Phase 0 static smoke checks: PASS"
