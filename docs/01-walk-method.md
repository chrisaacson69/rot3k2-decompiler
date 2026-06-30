# 01 — The bytecode walk method (how we do this, every time)

The repeatable procedure for naming ROTK2's bytecode, tuned for **token discipline** (no agents, no
re-deriving the same thing twice) and reuse of the KOEI family pattern.

## Persistent derived source — regenerate per LEVEL, not per read

The decompiled C is a **committed artifact** under [`source/`](../source/): `source/asm/bankNN.asm`
(VM-asm) + `source/c/bankNN.c` (structured C). **Read from these files**; never re-decompile a sub
just to read it. Regenerate **once per walk level** — after a level's labels land in
`mesen-labels.toml`, so the next level's C shows the new names:

```
cd tools && py -3 regen_source.py            # all bytecode banks
cd tools && py -3 regen_source.py 0 18        # only the banks whose labels just changed
```

That is the whole point of levels: regenerate so callee names propagate upward, but pay the
regeneration cost once per level, not once per sub.

## The four phases

1. **Cross-bank hierarchy (global, once).** Find the real call graph — *including the calls that mask
   it*. Then order banks bottom-up: by **what they call** (a bank that calls another is above it),
   tie-broken by **fewest functions first**. `tools/bank_hierarchy.py` extracts the edges.
2. **Per-bank leaves-first.** Within a bank, name the subs that call only already-named subs first,
   then work up. `bc_match` the bank against its NA2 analog first to inherit the shared-library half,
   then read the ROTK2-specific remainder.
3. **Top-down verify (per bank).** After a bank is named, trace its entry points downward through the
   named subs; fix any name that doesn't cohere with how it's actually used.
4. **Cross-bank verify (at the end).** Trace boot→endgame across banks; confirm every cross-bank edge
   is coherent. Then the data-walk.

## Cross-bank edge types (and the masking trap)

A naive "CALL_abs target → bank" is WRONG because `$8000-$BFFF` addresses collide across banks and the
real cross-app calls are indirect. The three real edge kinds:

- **CALL_abs → `$C000-$FFFF`** = the shared OS/UI library (bank 30 bytecode + fixed bank 31). Always
  resolvable, grounded first. Not an ordering edge (it's the bottom).
- **CALL_abs → `$8000-$BFFF`** = a **co-resident** bank in the *other* window (MMC5 keeps an `$8000`
  lib + an `$A000` app mapped together). The target bank is the loadout partner, not encodable in the
  address — declare it as a co-resident hint once known.
- **`syscall_call_banked_routine` (syscall id 2, `$F944[2]` → `$FA6B`)** = the explicit cross-**app**
  dispatch. Form in C: `vm_syscall(2, 2, BANK, …)` where **target app bank = BANK & 31** and the `2`
  selects entry `$FAA0[2]` (the app's standard entry). **This is ROTK2's masking edge** — the analog
  of NA2's `call_in_bank_dcd1` trampoline. The `$8000` "library" banks are really **dispatchers** that
  drive `$A000` app banks through this syscall; CALL_abs analysis alone hides that.

## Derived hierarchy (2026-06-30)

Window map: `$A000` app-logic = {0,2,3,4,5,6,7,9,10,11,12,21}; `$8000` shared-lib/dispatch =
{1,8,13,15,17,18}; `$C000` semi-fixed shared lib = 30 (done); fixed = 31 (done).

Explicit cross-app edges (syscall id2): **bank 1 → {4,6,7}**, **bank 8 → {9}** (+ dynamic banks). So
banks 1 and 8 are dispatchers *above* those apps; the apps call back into their lib via co-resident
CALL_abs → co-resident **groups** (8+9 = battle, mirroring NA2; 1+{4,6,7} = a command/UI subsystem).

- **Bottom (done):** bank 30 bytecode + bank 31 fixed.
- **Pure leaves (call only own + shared):** **bank 0** (66, record/game-state API) and **bank 18** (20,
  `$8000` lib leaf). Walk smallest-first → **18, then 0**.
- **Co-resident groups, bottom-up within each:** resolve as walked (declare `coresident_N` hints in
  `games.toml` as the partner becomes clear), engine/helper bank before its command/dispatch bank.
- **Remaining apps** (2,3,5,10,11,12,21) sit above their co-resident `$8000` lib; **dispatchers 1,8**
  near the top.

## Data offsets — ground against the manual

Field meanings (record schemas, the `$71D4` stride-34 array, province `$73F4` stride-25, the `$A8xx`/
`$B9xx` banked tables) are **schema-dependent**: predicates are named by their demonstrable byte/bit ops
now, and the meanings get grounded in the **data-walk** against the official manual —
**ROTK2 manual:** https://www.digitpress.com/library/manuals/nes/Romance%20of%20the%20Three%20Kingdoms%20II.pdf
(scanned PDF; extract embedded JPEGs and read visually, cross-validate with formula-sanity — the
family method). Build the KOEI manual library alongside NA1/NA2.
