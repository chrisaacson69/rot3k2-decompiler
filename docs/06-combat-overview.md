---
status: active
created: 2026-06-30
---
# Combat overview — two battle systems + conquest aftermath

> ROTK2 has **two** ways a battle resolves: the full **tactical hex/grid engine** (player-visible, banks
> 8-12) and an **auto-resolved field simulation** (`simulate_field_battle`, bank 4) for off-screen AI
> battles. Both feed the same **conquest aftermath** (bank 15) that redistributes officers and troops
> when a province changes hands.

## Launching a battle
A war command (`launch_attack $A69B`, bank 2) stages the marching officers, sets the battle params
(`conquest_target_prov $7C07`, `conquest_attacker_prov $7C09`, `battle_troop_counts`), and invokes the
battle subsystem. `mem_7C5F` carries the **coop mode** (joint attacks). Whether the player watches the
hex battle or the AI auto-resolves depends on the on-screen flag.

## The auto-resolved simulation (bank 4) — the interesting shortcut
`simulate_field_battle $B0BB` resolves a battle **without the grid**: it computes each side's military
power (`calc_province_military_power` = Σ over officers of troops·morale·stats), applies casualties by
power ratio over a few rounds (`apply_battle_casualties_all`), and sets the outcome code
`battle_outcome $7BF4` (win/lose/duel/retreat). This is how the AI fights dozens of off-screen battles
per turn cheaply — the same casualty math the tactical engine uses for its final tally, just without the
per-cell simulation.

## The tactical engine (banks 8-12) — the co-resident battle group
Like the strategic cluster, the battle code is a `$8000` library + `$A000` apps mapped one-at-a-time:
- **Bank 8** — battle command/action layer (`battle_dispatch_cmd`; dispatches to 9-12 via syscall-2).
- **Bank 9** — battle AI (`run_ai_side_units`: per-unit duel→special→move→attack→flee).
- **Bank 10** — controller (`battle_phase_dispatch`: init, deployment, player move/recruit/inspect).
- **Bank 11** — duels + special combat (multi/charge attack) + retreat + post-battle resolution.
- **Bank 12** — setup/orchestration (`battle_setup_dispatch`: load terrain, deploy all sides, AI strategy).

The shared 12×13 grid is `battle_grid_flags $7DF4` (occupancy) + `battle_grid_terrain $7D58`; staged
units in `battle_side_records $7BF5` (stride 9) and `grid_cell_units $7C45`. Full detail in
[07-tactical-engine](07-tactical-engine.md).

## Conquest aftermath (bank 15)
When a province falls, **`process_conquest $88DB`** runs: `setup_conquest_sides` (attacker/defender),
`merge_officers_by_mode` (coop modes from `mem_7C5F`), `transfer_spoils` (troops/gold),
`process_captives` (`handle_captured_officer` = execute / release / recruit, with the player UI or an AI
roll), `clear_eliminated_ruler` + `transfer_eliminated_holdings` when a ruler is wiped out, and the
unification reward/special events (`run_special_event`). Officer redistribution after any battle —
captured/dispersed/retained — flows through `resolve_battle_aftermath` (bank 4) + bank 15's buckets.
