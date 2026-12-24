# ThreePiece

An arc-based, open-world pirate game built for Roblox using **Rojo**, **Wally**, **Selene**, and **StyLua**, managed with **Rokit**.

## Prerequisites
- [Rokit](https://github.com/rojo-rbx/rokit) (`rokit` is installed in `~/.rokit/bin`)
- [Roblox Studio](https://create.roblox.com/) with the **Rojo** plugin installed (`rojo plugin install`)

## Quick Start
1. **Install toolchain & packages:**
   ```powershell
   rokit install
   wally install
   ```
2. **Start Rojo live sync:**
   ```powershell
   rojo serve
   ```
   Then open Roblox Studio → **Plugins** → **Rojo** → **Connect**.
3. **Build a `.rbxl` file:**
   ```powershell
   rojo build -o ThreePiece.rbxl
   ```

## Code Quality
```powershell
selene src/
stylua --check src/
```

## Project Structure
- `src/server/` — Server bootstrapper & `Services/`
- `src/client/` — Client bootstrapper & `Controllers/`
- `src/shared/` — Shared `Config/`, `Types/`, and `Remotes/`
- `src/character/` — `StarterCharacterScripts`
- `src/first/` — `ReplicatedFirst`
- `Packages/` — Wally dependencies (`Promise`, `Trove`, `Signal`)
