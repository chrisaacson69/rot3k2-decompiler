---
status: active
created: 2026-06-30
---
# AI architecture — the strategic brain

> ROTK2's AI reuses the player's command pipeline: instead of a separate AI engine, the AI *scores*
> candidate commands, picks the best, sets the same `cmd_*` regs, and calls the same
> `run_command_march` driver. The intelligence is in the scorers (bank 1) and the per-province
> decision loops (banks 3 & 4). Difficulty `mem_7844` is a global multiplier woven through every score.

## Two AI entry points
The turn loop runs a different AI for the capital vs the other provinces:
- **`ai_run_capital_turn $B58D` (bank 4)** — the main ruler-province brain. Runs the diplomacy/intrigue
  phase (`ai_run_diplomacy_phase`), then N rounds of `ai_run_{search,recruit,develop}_actions`, then the
  domestic-action suite via the dispatch table `ai_dispatch_action $BDB7` (`ai_invest_stat`,
  `ai_improve_support/flood/commerce`, `ai_buy_food/soldier_capacity`, `ai_recruit_free_officer`,
  `ai_promote_general/advisor`, `ai_reward_disloyal`). Action count scales with the lord's charm
  (`ai_charisma_action_count`) and difficulty.
- **`ai_run_subject_province $B873` (bank 7)** — the non-capital governor turn: pursue the ruler's
  strategy target, accept surrender, or run the local governor (`ai_run_governor_turn` swaps the record
  context and chooses+marches a command like a mini player turn).

## The scorers (bank 1) — shared with the player's "is this worth it" gating
A uniform suite returns a 0-100 desirability, all reading the schema fields + a difficulty term:
`score_attack`, `score_recruit`, `score_diplomacy`, `score_persuade`, `score_develop`(+politics/+arms),
`score_appoint`, `score_market`, `score_reward_officer`, `score_officer_loyalty`. The AI rolls
`vm_rng_mod(100) < score` to decide; the player path reuses several for success rolls.

## Decision + resolution (bank 3)
`ai_run_province_turn $A693` is the per-province decider: it tries, in priority order,
`ai_try_develop` → `ai_try_extort` (plunder a weaker neighbor) → search/recruit → attack
(`ai_pick_attack_target`/`ai_pick_attack_route`/`ai_try_attack`), each gated on a scorer. Diplomacy
candidates come from `ai_consider_neighbors`/`ai_find_threat_province`/`ai_pick_defector`. Whatever it
picks, it lands in the **shared** `run_command_march $B231` → `resolve_command_outcome` (keyed on
`cmd_type`), so AI and player outcomes are identical code: `dispatch_diplo_action`, `resolve_persuade`,
`resolve_search`, `resolve_market`, the battle-casualty math.

## Why this is clean
Because the AI is "pick a command + reuse the driver," there is **no duplicated game logic** — the AI
can only do what the player can, and every effect flows through one `apply_*` set. The auto-resolved
field-battle simulation (`simulate_field_battle`, bank 4) is the one place AI combat diverges from the
player's tactical battle — see [06-combat-overview](06-combat-overview.md).
