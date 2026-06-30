# ROTK2 decompiler — documentation

Romance of the Three Kingdoms II (NES, USA; KOEI, the 5th game in the family decompiler series after
ROTK1, NA1, GK, NA2). The decompiled C, bytecode disassembly, and labels are in `../source/` and
`../mesen-labels.toml`; this folder is the human-readable walkthrough.

## Architecture walkthrough (read in order)
The KOEI strategy games share one architecture — a per-province turn loop dispatching to command
handlers, with a tactical battle sub-game — so these chapters follow the *game's* flow, not bank order.

| # | chapter | what it covers |
|---|---|---|
| 00 | [recon](00-recon.md) | first-contact: MMC5, the 219-opcode VM fingerprint, bank census |
| 01 | [boot & dispatch](01-boot-and-dispatch.md) | RESET→VM, the bytecode VM, syscalls, the $B7 32-bit ALU, cross-bank calls |
| 02 | [control flow](02-control-flow.md) | the strategic turn loop, co-resident lib/app split, command dispatch, the march driver |
| 03 | [player commands](03-player-commands.md) | the command families + the **record schema** (manual+string-verified) |
| 04 | [AI architecture](04-ai-architecture.md) | the scorer suite, capital vs governor AI, the shared driver |
| 05 | [events & lifecycle](05-events-and-lifecycle.md) | the annual world engine: harvest/tax, aging/death/defection, disasters, victory |
| 06 | [combat overview](06-combat-overview.md) | the two battle systems (tactical + auto-sim) + conquest aftermath |
| 07 | [tactical engine](07-tactical-engine.md) | the 12×13 grid battle: phases, units, combat math, duels |

## Reference
- **[MEMORY_MAP.md](MEMORY_MAP.md)** — the full ROM+RAM layout: every PRG bank's role, data-bank
  content, the SRAM record arrays + working-variable map, the zero-page VM register file.
- **[walk-method.md](walk-method.md)** — how the decompiler walk was done (the reusable family method).
- `koei-nes/tools/RECORD_SCHEMAS.md` — the full per-title record field maps.

## What's distinctive about ROTK2
- The AI has **no duplicated game logic** — it scores commands and reuses the player's
  `run_command_march` driver and `apply_*` effects (ch. 04).
- **Two battle resolutions** converge on one casualty model: the visible tactical grid and an
  auto-resolved field simulation for off-screen AI battles (ch. 06).
- The bytecode is 16-bit; a **$B7 ext-op 32-bit ALU** (a two-register postfix stack machine) handles
  the gold/score/troop math (ch. 01).
