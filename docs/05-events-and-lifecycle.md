---
status: active
created: 2026-06-30
---
# Events & lifecycle — the annual/seasonal world engine

> Between turns, the world advances on its own: months and years tick, harvests and taxes come in,
> officers age and die, the disloyal defect, and random disasters strike. All of it lives in
> **bank 13** (`$8000` world-turn library), co-resident with the strategic turn loop and reading the
> event/message strings from data **bank 14**.

## The world turn
`process_world_turn $8235` is the season/year driver, called at turn boundaries. In order:
1. **Advance time** — increment `cur_month $6008`; on rollover, `cur_year $6006`; redraw the date header.
2. **Income** — `run_food_harvest` (each province collects rice in July, capped 30000) and
   `run_gold_tax` (gold in January); both read population, land value, flood control, People's Loyalty.
3. **Officer lifecycle** — `run_annual_officer_processing` over all 16 rulers: `check_officer_death`
   (age vs the lifespan table `$AAB6`), succession (`has_province_heir`), `process_officer_annual`
   (aging/defection), and the free-officer sweep + `spawn_free_officer` (new wandering officers appear).
4. **Defection** — `run_defection_sweep`: low-loyalty officers may defect or `officer_declares_
   independence` (a new ruler is born in a free slot).
5. **Random events** — `roll_random_event` (chance table `$AA05`) fires disasters
   (`event_plague/flood/famine/locust/quake`); spreading events (`run_spreading_event`) propagate to
   adjacent provinces via the adjacency table.
6. **Migration & redraw** — `run_officer_migration`, `recompute_province_power`, redraw the map.

## Game end
`check_unification $81C3` tests whether all 41 provinces share one ruler; on victory the endings bank
(**18**) runs `ending_entry_dispatch` (victor mural + "In %3d A.D. %s unified…" narration, text in
banks 25/26). See [MEMORY_MAP.md](MEMORY_MAP.md).

## Officer/province event effects
`apply_event_to_province` applies a typed effect (growth/flood/plague/quake) to a province's stats and
officers; `draw_map_popup` + the `event_*` subs animate the affected provinces. Province growth
(`grow_population`, `run_food/gold` accumulation) is the positive side of the same machinery.

## Where the data lives
Bank 13 is bytecode; its strings are in **bank 14** (event/disaster messages, resolved via
`coresident_13=[14]`). The lifespan/chance tables (`$AAB6`, `$AA05`, `$AAB6`) are in bank 13's own data
tail. The officer roster (names, birth years, portraits) is loaded at scenario start from banks 24/25/27
(`load_scenario_officers`, [03-player-commands](03-player-commands.md) schema).
