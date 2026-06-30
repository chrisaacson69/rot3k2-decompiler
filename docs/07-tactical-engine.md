---
status: active
created: 2026-06-30
---
# The tactical battle engine — the 12×13 hex/grid

> The player-visible battle: officers' units maneuver on a 12×13 grid, attack adjacent enemies, fight
> duels, set fires, and flood the field. It's a phase machine (`battle_phase $7D09`) shared across the
> co-resident battle banks 8-12, all reading one grid in SRAM.

## The grid + unit state
- **`battle_grid_flags $7DF4`** — 12×13 cells, per-cell occupancy/unit reference.
- **`battle_grid_terrain $7D58`** — per-cell terrain/type (affects move cost, fire, defense).
- **`battle_side_records $7BF5`** (stride 9) — the participating sides (attacker/defender + coop allies);
  each side's units hang off it. `grid_cell_units $7C45` indexes unit lists by cell.
- A unit = a battle-deployed officer; its grid position packs into officer **+18** (`col<<4 | row`).
  `battle_cursor_col/row $7D1A/$7D1B` = the active cell; `battle_active_unit`/`battle_target_unit`.

## Setup → phases (bank 12 then 8/10)
`battle_setup_dispatch` loads the province's terrain (`load_battle_terrain`, the grid template from the
province SRAM +107 block, `aftermath_grid $7863`), deploys all sides (`deploy_all_sides`), and runs
`ai_battle_strategy` for the AI sides. Then `battle_dispatch_cmd $8003` (bank 8) drives the turn phases
via `battle_phase_dispatch` (bank 10): each side acts in turn — the player moves/attacks via input,
the AI via `run_ai_side_units $AD26` (bank 9).

## A unit's turn (bank 9 AI / bank 10 player)
`run_unit_ai_turn` decides, in order: **duel** an adjacent champion → **special** (fire/flood/ploy) →
**move** toward target (`ai_decide_movement`, pathing over passable cells) → **attack** an adjacent enemy
→ **flee**. The player path mirrors this through the unit command menu (move/attack/duel/special/wait).

## Combat math (bank 11)
`resolve_*_attack` (single/charge/coordinated/surprise) computes damage from attacker war + soldiers +
arms + terrain, scaled by morale/training; **duels** (`resolve_duel`) pit two champions
(`duel_champions $7D3E`) in HP rounds (`input_amount $7D02` = duel HP) with stat-based hit rolls, and
the loser may be captured or killed. Hazards (`process_battle_hazards`: fire spread, flood) use
`hazard_param_a/b $7C25/$7C26`. Casualties accumulate into the side records.

## End → aftermath
Battle ends when a side is wiped or retreats (`check_unit_auto_retreat`); `run_post_battle_resolution`
(bank 11) tallies survivors and hands off to the conquest aftermath (bank 15,
[06-combat-overview](06-combat-overview.md)) if the province changed hands. The same
`apply_battle_casualties_all` final-tally math is shared with the auto-resolved simulation — the grid
engine and the AI shortcut converge on one casualty model.
