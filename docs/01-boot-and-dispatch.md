---
status: active
created: 2026-06-30
---
# Boot, the bytecode VM, and dispatch — Romance of the Three Kingdoms II

> ROTK2 is a **bytecode game**: almost nothing is native 6502. The fixed bank ($C000-$FFFF) holds a
> 219-opcode stack VM, a syscall API, and a 32-bit ALU; everything above it — the entire game — is
> bytecode in the 8K paged banks. Boot just starts the VM and hands it `os_main`.

## Boot
RESET `$F500` → `init_mmc5_banking $F55F` ($5101-16 PRG/CHR mode + bank regs), `init_apu_sound`,
clear RAM → `JMP $E0EA`. **`os_main $E0EA` is itself bytecode** (`jsr vm_entry`): it clears the SRAM
working area ($6000-$7FFF), then drives the title/new-game/main mode loop via `boot_mode_dispatch`
keyed on **`mem_7C60`** (boot/screen-mode selector). NMI = `$F671` (scroll/APU); IRQ/BRK = `$FF66`
(bare RTI — timing rides NMI, HW IRQ ignored, like NA2).

## The VM (the family crown jewel, transferred with ZERO code changes)
- **`vm_entry $E4D1`** — frame-save fingerprint: pull the inline-operand pointer, copy the 8-byte frame
  ($00-$07) to ($02)-9. Regs: `vm_sp $02`, `vm_fp $04`, `vm_ip $06`.
- **`vm_dispatch $E515` = vm_entry + 0x44** — the family-invariant offset HOLDS. `LDA ($06),Y` fetch
  opcode → index handler tables **`$ECE6` (lo) / `$EDE6` (hi)** → `JMP ($00)`.
- **Exactly 219 opcodes implemented** (256 − 37 default-handler slots at `$EC52` = `brk;jmp dispatch`,
  the family invariant). Opcodes $EB-$FF are those no-op slots (inert padding in the stream).
- VM-call stub = bytes **`20 d1 e4`**; 162 `vm_op_*` handlers named in `[prg.bank31]`.

## Syscalls — the bytecode→native API
ROTK2 uses a **fake-BRK via a PRIVATE vector**: invokers set the id in `$50`, push a fake return, and
`jmp ($FFDE)`. (Real IRQ/BRK is `$FFFE`=$FF66; the private `$FFDE`=`syscall_dispatch $F91A`.) `$F91A`
saves A/X/Y, `id = $50 asl`, indexes **`syscall_table $F944`** (31 entries, id0 = reset), `jmp ($0068)`,
central return `$F93D`. The 31 handlers (set_prg_bank id3, set_chr_banks id5, set_sprite id9,
palette_write id10, rng_next id12, wait_nmi id14, read_controller id15, play_music id26, …) are named;
`build_syscall_names` resolves all 31 → real names so bytecode renders `vm_syscall(id, …)` legibly.

## The 32-bit ALU — opcode $B7 ("ext_op")
KOEI's bytecode is 16-bit, but gold/score/troop math needs 32 bits. Opcode **`$B7`** + an index byte
dispatches through **`ext_op_table $EF33`** to a postfix stack machine on a **two-register file**:
**regA = $08-$0B, regB = $0C-$0F**, aux stack via $ECAC/$EC95. The 25 ext-ops: `ext_add32/sub32/mul32/
div32/mod32`, `eq32/cmp_lt/le/gt`, `swap_ab`, `pop_to_a/b`, `store_a_at_b/_pop/_frame`, `load_b_frame`.
(These render as `// ext_op ext_add32` comments — the decompiler folds the simple 16-bit math but leaves
the 32-bit sequences annotated.)

## Cross-bank calls (the masking edges)
Two mechanisms, both auto-resolved by the decompiler now: **`call_in_bank $F412`** (window, bankval,
addr, args; target bank = `bankval & 31`) — the general cross-bank call (224→bank0, 240→bank16-data,
238→bank14, …); and **syscall id2 `syscall_call_banked_routine`** (`vm_syscall(2, 2, BANK)`, target =
`BANK & 31`) — how the `$8000` dispatcher libs invoke the `$A000` command apps. See
[02-control-flow](02-control-flow.md) and the bank table in [MEMORY_MAP.md](MEMORY_MAP.md).
