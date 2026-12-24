# ThreePiece — Project Rules & Architecture Guide

## Overview
ThreePiece is an arc-based, *One Piece*-inspired open-world pirate game on Roblox.
- **IP Safety:** All character names, fruit/ability names, factions, islands, and assets must be **original or inspired**—never copy trademarked names, logos, or copyrighted assets directly.
- **Monetization:** Never lock core gameplay, islands, or progression behind paywalls. Favor cosmetics, fair convenience, pity systems, and seasonal passes.

## Toolchain & Workflow
- **Toolchain Manager:** Rokit (`rokit.toml`) manages `rojo`, `wally`, `selene`, and `stylua`.
- **Sync:** `rojo serve` syncs `src/` into Roblox Studio; `rojo build -o ThreePiece.rbxl` builds a standalone place file.
- **Lint & Format:** Run `selene src/` and `stylua --check src/` before committing.

## Architecture (Single-Script Pattern)
- `src/server/` (`ServerScriptService.Server`): `init.server.luau` loads all `Services/` modules (`:Init()` then `:Start()`).
- `src/client/` (`StarterPlayerScripts.Client`): `init.client.luau` loads all `Controllers/` modules (`:Init()` then `:Start()`).
- `src/shared/` (`ReplicatedStorage.Shared`): Shared configs, types, utilities, and remote definitions.
- `src/character/` (`StarterCharacterScripts.Character`): Character-scoped scripts.
- `src/first/` (`ReplicatedFirst.First`): Early client bootstrap / loading screens.
- `Packages/` (`ReplicatedStorage.Packages`): Wally dependencies (`Promise`, `Trove`, `Signal`).

## Coding Standards
- **Strict Typing:** Always start Luau files with `--!strict`.
- **Server Authority:** Never trust client state for damage, currency, inventory, cooldowns, or movement validation. Validate all `RemoteEvent` / `RemoteFunction` inputs on the server (type checks, range checks, rate limiting).
- **Cleanup:** Use `Trove` for connections, instances, and per-player/per-session cleanup to prevent memory leaks.
- **World Scale:** Sea bounds are centered at `(0, 0, 0)` (~14,000 × 14,000 studs) with `StreamingEnabled` enabled.
