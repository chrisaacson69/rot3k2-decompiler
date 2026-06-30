# 00 — First-contact recon (2026-06-30)

Romance of the Three Kingdoms II (USA), KOEI NES **game 5**. The goal of recon is to **classify the
architecture before choosing a method** — and the answer here is decisive: ROTK2 is **NA2's MMC5
sibling**, so the whole NA2 MMC5 toolchain (8K banks, `$A000` bytecode window, `data_xref`, hardware
multiplier) is the template to **reuse, not rebuild**.

## iNES / NES 2.0 header

`4e 45 53 1a 10 20 52 08 00 00 90 00 00 00 00 01`

| byte | value | meaning |
|---|---|---|
| 4 | `0x10` | PRG-ROM = 16 × 16K = **256 KB** |
| 5 | `0x20` | CHR-ROM = 32 × 8K = **256 KB** (NA2 had 128K — **2×**) |
| 6 | `0x52` | battery (bit1), mapper low nibble = `5` |
| 7 | `0x08` | bits 2–3 = `10` ⇒ **NES 2.0**; mapper high nibble = `0` |
| 10 | `0x90` | 32 KB non-volatile (battery) PRG-RAM |

⇒ **mapper 5 = MMC5.** File size 524304 B = 16 (header) + 256K PRG + 256K CHR. Not a second format
break — same mapper as NA2 (game 4); ROTK1/GK were MMC1.

## Vectors & boot

Fixed region = last 8K (MMC5 bank 31) at `$E000-$FFFF`; bank 30 at `$C000` is effectively a second
fixed bank (together = last 16K, mapped at `$C000-$FFFF`).

- **RESET = `$F500`** (identical to NA2) → `SEI/CLD`, PPU off, vblank-wait warmup, `LDX #$FD/TXS`,
  then an init `JSR` chain (`$F5BA $F543 $F55F $F5A2 $F5AB $F5DF …`).
- **NMI = `$F671`** (NA2 `$F641`); **IRQ/BRK = `$FF66` = bare `RTI`** (`40`) — HW IRQ ignored,
  timing driven off NMI, like NA2.
- `$E000` = `JMP $E0EA`; **OS main = `$E0EA`** opens with `20 d1 e4` (`jsr vm_entry`) → OS main is
  itself bytecode (cf. NA2 `$E10C`).

## Bytecode VM fingerprint (the crown jewel transfers)

- **`vm_entry = $E4D1`**: `PLA→$08/$09`, `PLA→$00/$01` (pull the inline-operand return pointer),
  compute `($02)−9 → $0C/$0D`, copy the 8-byte frame `$00–$07` to `($0C),Y` — the family signature.
  VM regs `vm_sp=$02 / vm_fp=$04 / vm_ip=$06`.
- **`vm_dispatch = $E515` = `vm_entry + 0x44`** (family-invariant offset holds): `LDA ($06),Y`,
  16-bit IP increment, `TAX`, `LDA $ECE6,X / LDA $EDE6,X`, `JMP ($00)`.
- **`handler_lo = $ECE6`, `handler_hi = $EDE6`.**
- VM-entry stub bytes = **`20 d1 e4`** (NA2: `20 14 e4`). The decompiler retargets on these alone.

## Bank map (8K windows; preliminary)

Per-bank scan of byte `+0` (window-JMP header) and `+3` (the `20 d1 e4` stub):

- **Bytecode banks (stub present, 20):** 0,1,2,3,4,5,6,7,8,9,10,11,12,13,15,17,18,21 + fixed 30,31.
- **Window (from clean own-window JMP header):** `$8000`-linked **{1, 8, 13, 15, 17, 18}**;
  `$A000` app-logic **{0, 4, 5, 6, 7, 9, 10, 11, 12, 21}**.
- **Banks 2, 3** start `JMP $E0EA` (→ fixed OS main) so the header can't place their window — resolve
  via the own-call `operand & 0x1FFF` pass (NA2 method) during the walk.
- **Data/native (no stub):** 14, 16, 19, 20, 22–28; **bank 29 = all `$FF` padding**.
- Bank 0 verified: `JMP $A401` + stub → `bank_base = $A000`.

## Open items (do NOT guess — surface in the walk)

1. **Syscall dispatch mechanism.** `$FFF8` word = `$FFFF` (no NA2-style private vector); HW IRQ/BRK is
   a bare `RTI`. The syscall dispatcher will surface in the OS-bytecode walk (in NA2 it was a
   bytecode-called native, `$EE29`, that the native-floor pass first missed).
2. **Bank 2/3 windows** — own-call `operand & 0x1FFF` test.
3. **`extop_dispatch` / `extop_table`** (the `$B7` 32-bit-math sub-dispatcher) — locate during the VM
   handler census / OS walk.
4. **256K CHR-ROM extraction** (nes-render; 2× NA2, 1K CHR banks).

Engine constants → `koei-nes/tools/games.toml` `[rot3k2]`. Symbols → `mesen-labels.toml`.
