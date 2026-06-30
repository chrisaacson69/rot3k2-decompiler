# rot3k2-decompiler — Romance of the Three Kingdoms II (NES, USA; JP Nov 1990)

> KOEI's **5th** NES strategy title and the sequel to ROTK1 (game 1). Unlike its predecessor it
> rides the **MMC5** engine introduced by Nobunaga's Ambition II — so it is **NA2's sibling, not a
> second format break**: same mapper, same 8K-paged bytecode VM, same `$F500` boot. The one new
> wrinkle is **256K CHR-ROM, double NA2's 128K** (the first 256K-CHR title in the family). Thin game
> repo over the shared `koei-nes` engine library (sibling clone); imports it via `../koei-nes`.

## Status

First-contact recon done (2026-06-30). The **bytecode VM transfers** — same machine as
na1/ro3k/gk/na2, only the addresses moved; the family-invariant `dispatcher = vm_entry + 0x44`
offset holds again.

| const | value | note |
|---|---|---|
| mapper / CHR | MMC5 / **256K CHR-ROM** | like NA2 (MMC5), but 2× the CHR; ROM file = 524304 B, NES 2.0 |
| battery PRG-RAM | 32K | `$6000-$7FFF` window |
| RESET / NMI / IRQ-BRK | `$F500` / `$F671` / `$FF66` (bare `RTI`) | RESET == NA2; HW IRQ ignored, timing off NMI |
| OS entry | `jmp $E000 → $E0EA` | OS main is itself bytecode |
| `vm_entry` / dispatcher | `$E4D1` / `$E515` (= entry+`0x44`) | family-invariant offset holds |
| `handler_lo` / `handler_hi` | `$ECE6` / `$EDE6` | verified in dispatcher body |
| bytecode banks | 8K windows; 20 carry the `20 d1 e4` stub | preliminary: $8000-lib {1,8,13,15,17,18}, $A000-app {0,4,5,6,7,9,10,11,12,21}, banks 2/3 TBD |
| fixed region | banks 30/31 (`$C000`/`$E000`) | `fixed_section = prg.bank31`, `banks_at_c000 = [30]` |
| syscall dispatch | **TBD** | no private vector (`$FFF8 = $FFFF`, unlike NA2); surfaces in the OS-bytecode walk |

## Entry point

Engine constants live in the `[rot3k2]` block of `koei-nes/tools/games.toml`; the symbol table (the
RE "linker output") is `mesen-labels.toml`. Render a bank's bytecode VM-asm with the shared toolchain:

```
cd ../koei-nes/tools && py -3 koei_vm.py disasm rot3k2 <bank>
```

## Chapters (the standard family set — to be filled as the walk proceeds)
- [00 — First-contact recon](docs/00-recon.md): header, MMC5 classification, vectors, VM fingerprint, bank map. ✅
- 01 — Boot & dispatch · 02 — Control flow · 03 — Player commands & record schema · 04 — AI architecture
  · 05 — Events & lifecycle · 06 — Combat overview · 07 — Tactical engine *(pending the walk)*

Cross-game record schemas: `koei-nes/tools/RECORD_SCHEMAS.md`. The ROM is **not committed**
(copyright); it lives at `rot3k2-decompiler/<rom>` per the local-paths resolver.
