---
status: active
created: 2026-06-30
---
# Player commands & the record schema

> The strategic core: each province turn the player picks a command, it routes to one of the `$A000`
> handler banks (see [02-control-flow](02-control-flow.md)), and an `apply_*`/`resolve_*` path mutates
> the records. This chapter carries the **record schema** — the thing you must get right to read any
> formula, manual-ground-truthed against the ROTK2 manual + the officer-card format string.

## Record schema (manual names + code offsets; full byte+word map in koei-nes/tools/RECORD_SCHEMAS.md)
Three arrays REUSE offsets with different meanings, so read fields by which record a var points to.
Only WORD fields auto-annotate (`ROTK2_FIELDS {2:list_next,4:general,8:gold,10:rice,12:troops}`); byte
stats stay raw and are documented here.

- **`officer_array $6031`**, stride 21 (most `argN`): `+0/+2 list-next ptrs · +3 flags · +4 INTEL ·
  +5 WAR · +6 CHARM` (the 3-stat block) `· +7 liege-province idx · +8 loyalty(0-100) · +12 soldiers(w,
  ≤10000) · +15 stationed-prov/255=free · +16 morale · +17 status(&3 captive,bit6 event) ·
  +18/19 battle orders · +30..33 relations (+33 marriage)`. Age is **derived** (`cur_year − birthyear`
  from the name table `$B847`).
- **`province_array $73F4`**, stride 25: `+2 officer-list head · +4 lead general · +6 People's-Loyalty ·
  +8 gold(w,≤30000) · +10 rice(w) · +14 owner-ruler idx · +16 flags(&3 policy,bit2 acted) ·
  +17 event-highlight · +20 land_value/+21 commerce/+22 flood_control (tentative) · +24 merchant cost`.
- **`ruler_array $71D4`**, stride 34 (16 slots; rulers are also officers): `+10 alliance-bitmask(w) ·
  +12 power(w) · +14.. affinity matrix (50B)`.

**The string oracle caught a schema bug:** the officer-card format string decodes to
`"Age/Soldr/Int/War/Charm"` drawn with args `(age, ->troops, +4, +5, +6)` → **+4=intel, +5=war**, which
corrected a code-only guess that had them swapped. (See [[feedback_data_labeling_earlier_in_pipeline]] —
strings are an independent oracle; front-load them.)

**Formula-sanity:** `score_attack` reads ruler/officer war + `get_lord_lead`; `calc_persuade_delta` reads
charm(+6) + affinity; develop math reads intel. All read sensibly with these fields → schema confirmed.

## Command families (the `$A000` apps)
Each app's handler is a thin UI wrapper: validate funds (`province.gold/rice`), pick the officer
(`collect_officers $BB75` → `officer_select_screen`), prompt amounts, then call the shared driver.

- **Bank 5** (domestic/officer): `cmd_train_troops`, `cmd_reward`, `cmd_market`, `cmd_transport`,
  `cmd_dismiss`, `cmd_appoint_general`, `cmd_search`, `cmd_set_orders` (battle orders +16/+18/+19).
- **Bank 7** (investment/info): `cmd_improve_support`, `cmd_flood_control`, `cmd_train_martial`,
  `execute_commerce`, `cmd_build_levee` (once/year land reclamation), `cmd_buy/sell_food`,
  `cmd_gift_gold_to_officer`; plus the info screens `list_ruler_provinces`/`list_province_officers`.
- **Bank 2** (war): `launch_attack $A69B` (sets `conquest_*_prov`, invokes the battle subsystem),
  `cmd_recruit_officers`, `cmd_persuade_officer`, `cmd_incite_revolt`, `cmd_transport`.
- **Bank 6** (diplomacy): `cmd_break_alliance`, `cmd_gift`, `cmd_threaten`, `cmd_propose_alliance`,
  `cmd_marriage`, `cmd_lure_officer`, `cmd_spy`, `cmd_release/return/send_defector`, + the advisor audience.
- **Bank 21** (develop/aid): `cmd_develop`, `cmd_aid_province`, `cmd_audience`, the OPTIONS menu.

## Resolution
A command sets `cmd_type $7D30` / `cmd_officer $7D38` / `cmd_target $7D34`, then `run_command_march`
drives it (march → evaluate → `resolve_command_outcome`). The `apply_*` effect-appliers
(`apply_recruit_result`, `apply_develop_gain`, `apply_battle_casualties_all`, `break_alliance`,
`declare_war`, `form_bond`) are shared between player and AI execution.
