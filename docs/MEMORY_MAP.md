# ROTK2 (NES, USA) — full memory map

Romance of the Three Kingdoms II, mapper 5 (MMC5), 256K PRG (32×8K banks) + 256K CHR-ROM, 32K battery
PRG-RAM. This map is the data-side companion to the code walk: every PRG bank's role, the SRAM/RAM
record + working-variable layout, and the data-bank content. Names are in `mesen-labels.toml`; this doc
is the structural overview. (Derived from the bytecode walk + native floor + data-walk, 2026-06-30.)

## PRG banks ($A000 window unless noted; fixed = $C000/$E000)

| bank | window | role |
|------|--------|------|
| 0  | $A000 | app record/state API + map/window UI + officer-list primitives (list_tail/collect_officers) |
| **1**  | **$8000** | STRATEGIC turn-loop + command dispatch + AI command-scoring + diplomacy (lib for apps 2-7/21) |
| 2  | $A000 | WAR / military commands (launch_attack, recruit/persuade/incite/transport) |
| 3  | $A000 | AI strategic decision + command-outcome resolution (run_command_march driver) |
| 4  | $A000 | AI capital brain + auto-resolved field-battle sim + post-battle officer redistribution |
| 5  | $A000 | player domestic + officer-management commands (train/reward/market/dismiss/appoint/orders) |
| 6  | $A000 | diplomacy/intrigue commands + advisor audience + province-detail screen |
| 7  | $A000 | domestic investment + info screens + AI non-capital (governor) turn |
| **8**  | **$8000** | TACTICAL-BATTLE command/action layer (lib for battle banks 9-12) |
| 9  | $A000 | battle AI (per-unit move/attack/duel/flee) |
| 10 | $A000 | battle controller (init, deployment, player move/recruit/inspect) |
| 11 | $A000 | duels + special combat (multi/charge) + retreat + post-battle resolution |
| 12 | $A000 | battle setup/orchestration (terrain load, deploy, AI strategy) |
| **13** | **$8000** | ANNUAL/SEASONAL world-processing engine (harvest/tax, aging/death/defection, disasters) |
| 14 | data | battle/event MESSAGE strings (~1KB) + tile/table data (~6.7KB) — `call_in_bank 238` |
| **15** | **$8000** | CONQUEST / province absorption + captives + reward events |
| 16 | data | UI strings (~2.1KB; officer-card/menus) + font/portrait TILE data — `call_in_bank 240` |
| **17** | **$8000** | NEW-GAME / scenario setup + custom-ruler creation (co-resident w/ bank 16) |
| **18** | **$8000** | endings/epilogue/victory cutscene |
| 19 | data | graphics/TILE data (~7.4KB) |
| 20 | data | text (~2.5KB) + tile/table data — `read_banked_data 244` (adjacency, draw data) |
| 21 | $A000 | player develop/aid/audience commands + OPTIONS menu (+ data tail via `read_banked_data 245`) |
| 22 | data | char/tile MAP + strings (the font code→tile table) |
| 24 | data | SCENARIO header data ($A004 stride-20, read via `read_banked_data 248`) + graphics |
| 25 | data | OFFICER base data / NAMES (133 short-string runs; `read_banked_data 249`, $A8xx name fields) |
| 26 | data | big TEXT blocks (~6.5KB: scenario/ruler names "Dong Zhuo…", ending narration) |
| 27 | data | officer/scenario TABLES + graphics (`read_banked_data 251`, $B4A4 officer-init stride-3) |
| 28 | data | (data/graphics) |
| 29 | — | empty ($FF fill) |
| **30** | **$C000** | FIXED: shared OS/UI/widget/record-accessor BYTECODE library (resolves in every bank) |
| **31** | **$E000** | FIXED: native 6502 floor + 162 VM opcode handlers + 31 syscall handlers + ext-op ($B7) ALU + OS kernel |

CHR-ROM: 256K (2× NA2) — tile/sprite graphics; not in this map (nes-render extraction TODO).

## SRAM / battery PRG-RAM ($6000-$7FFF) — the working game state

**Record arrays** (the persistent game world):
- `officer_array` **$6031** — 215 officer master records, stride 21. Fields: +4 intel, +5 war, +6 charm
  (bytes), +7 liege-province idx, +8 loyalty(b), +12 soldiers(w), +15 stationed-prov/255=free,
  +16 morale, +17 status flags, +18/19 battle orders, +30..33 relations(+33 marriage).
- `ruler_array` **$71D4** — 16 ruler/faction records, stride 34. +10 alliance-bitmask(w), +12 power(w),
  +14.. affinity matrix (50B). Rulers are also officers.
- `province_array` **$73F4** — 41 province records, stride 25. +2 officer-list head(w), +4 lead
  general(w), +6 people's-loyalty(b), +8 gold(w≤30000), +10 rice(w), +14 owner-ruler idx(b),
  +16 flags, +20 land_value / +21 commerce / +22 flood_control (tentative), +24 merchant cost.
- `free_officer_pool` **$77F5**, `adjacency_table` **$77F7**.

**Header/turn state** ($6005-$600A, $782A-$7846): `scenario`/`cur_year`/`cur_month`,
`active_ruler` $782A + `active_lord` $782C, `active_record` $782F (the record being processed),
`cur_command` $782E, `difficulty` $7844, `option_flags` $7845, `active_officer_count` $6009.

**Command pipeline** ($7D30-$7D76): `cmd_type`/`cmd_result`/`cmd_target`/`cmd_officer`/
`cmd_target_officer`/`recruit_target_prov`/`diplo_target_ruler`, develop amounts
`develop_town_amt`/`develop_flood_amt`, transfer amounts `transfer_troops`/`transfer_gold`.

**Tactical-battle state** ($7BF5-$7E0A, $7D00-$7D1F): `battle_grid_flags` $7DF4 (12×13 occupancy) +
`battle_grid_terrain` $7D58, `battle_phase` $7D09, `battle_cursor_col/row`, `deploy_cursor`/`deploy_state`,
`battle_side_records` $7BF5 (stride 9), `grid_cell_units` $7C45, `battle_troop_counts` $7C19,
`duel_champions` $7D3E, `coop_formation` $7D1E, `aftermath_grid` $7863, sides `conquest_target_prov`
$7C07 / `conquest_attacker_prov` $7C09, `captured_commander` $7C5D.

**Conquest state** ($7E00-$7E0A): `conquest_attacker`/`conquest_defender` (rulers), `attacker_bucket`/
`defender_bucket`, `battle_outcome` $7BF4, `conquest_is_player` $7E00.

**UI/scratch**: `open_window_count` $7920 + `window_origin_x/y` $791A/$791B, `select_mode` $7916,
`select_flags` $7926, `officer_work_list` $7A0F, `target_prov_list` $7BE1, cursors $785E/$7860/$7C90,
`war_gauge_level` $7915, text buffers $7D7A/$7E0E, name-entry $7D3B, custom-ruler stat buf $7D4B.

**Zero page**: VM regs `vm_sp` $02 / `vm_fp` $04 / `vm_ip` $06, dispatch ptr $00; ext-op 32-bit
register file regA $08-$0B / regB $0C-$0F; syscall id $50, marshalled args $4E+.

## ROM string banks
Per-bank UI text lives in each bytecode bank's own data tail (msg_* labels). Shared UI/event text is in
the data banks: bank 14 (event/battle messages, via coresident 13→14), bank 16 (officer-card/menus, via
coresident 15→16). Officer/ruler NAMES + scenario narration are in banks 25/26. All strings are plain
ASCII (NUL-term, $0A newline, %Nd format, $1B escape) — decoded by `extract_strings.py`.

## Status
Code: all 18 bytecode banks + the fixed floor named. Data: record schemas grounded, ~316 strings,
~100 RAM/SRAM vars, jump+ROM tables named. Remaining: per-byte naming of the graphics/tile blobs
(banks 19/24/27, low value — art) and the officer name-data tables in 25/26 (the roster), CHR extraction.
