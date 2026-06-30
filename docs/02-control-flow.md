---
status: active
created: 2026-06-30
---
# Control flow — the strategic turn loop & command dispatch

> The skeleton every KOEI strategy game shares: a per-province turn loop that, for each province, either
> shows the player a command menu or runs the AI, dispatches the chosen command to a handler bank,
> and resolves it. In ROTK2 this lives in **bank 1** (the `$8000` strategic library co-resident with
> every strategic app), with the apps 2-7/21 supplying the handlers.

## The co-resident architecture
ROTK2's strategic code is split lib-vs-app, mapped one-at-a-time into the MMC5 windows:
- **Bank 1 = the `$8000` command library** (`run_turn_loop`, `dispatch_command`, the AI scorers,
  diplomacy primitives, `animate_army_march`). It is co-resident with the active `$A000` app.
- **Banks 2-7, 21 = the `$A000` command apps** (war, AI-resolve, player-domestic, diplomacy, …). Each
  app calls bank-1 helpers via co-resident `CALL_abs $80xx`; bank 1 dispatches *to* the apps via
  syscall-2. Proof: 19/20 of bank 2's `$80xx` calls land on bank-1 sub-starts → `coresident_N=[1]`.

This is the same shape as the **battle group** (bank 8 = the `$8000` battle library, co-resident with
the `$A000` battle banks 9-12) — see [06-combat-overview](06-combat-overview.md).

## The turn loop
`run_strategic_turn $8397` → **`run_turn_loop $8194`** walks the province list (`province_turn_order
$7807`); for each province it sets `active_record $782F` and, if owned by the active ruler, runs the
province turn — `run_player_province_turn $8058` (human) which opens the command screen and reads input,
or the AI path (bank 4, see [04-ai-architecture](04-ai-architecture.md)). `active_ruler $782A` /
`active_lord $782C` track whose turn it is.

## Command dispatch
`cur_command $782E` packs **hi-nibble = category, lo-nibble = sub-command**. The menu
(`strategic_command_menu $998E`) sets it; **`dispatch_command $8003`** maps the category through the
table at `$9E4E` to a handler bank and fires `vm_syscall(2, 2, bank)`. Each app bank has its own
sub-dispatcher (`dispatch_command_b5/b6/b7`, `dispatch_player_command` in 21) that indexes a per-bank
command→handler table by the lo-nibble.

| category → | bank | family |
|---|---|---|
| war / military | **2** | `launch_attack`, recruit/persuade/incite/transport, march staging |
| domestic + officer mgmt | **5** | train, reward, market, transport, dismiss, appoint-general, search, orders |
| diplomacy / intrigue | **6** | break/gift/threaten/ally/incite/lure/spy/marriage/release/return |
| domestic investment + info | **7** | support/flood/commerce/levee/food/gift + officer/province list screens |
| develop / aid / options | **21** | develop, aid, imperial audience, the OPTIONS menu |

## The command driver (the elegant part)
Most commands don't apply an effect inline — they call **`run_command_march $B231` (bank 3)**: it
animates the chosen officer marching to the target province, evaluates the target per-step
(`eval_command_target`), and resolves the outcome via `resolve_command_outcome` keyed on `cmd_type
$7D30`. The same driver serves **both** the player and the AI — the player path sets up `cmd_*` regs and
calls it; the AI path (`ai_run_province_turn`) does too. That unification is why player and AI commands
share the resolution/diplomacy/casualty code. See [03-player-commands](03-player-commands.md).
