#!/usr/bin/env python3
"""
regen_source.py - regenerate the persistent derived source for ALL ROTK2 bytecode banks.

Token discipline: the decompiled C is COMMITTED under source/ and read from there; we regenerate it
only ONCE PER WALK LEVEL (after a level's labels land, so the next level reads the new names) -- NOT
on every read. Run this after finishing a bank/level, then read source/c/bankNN.c directly.

  py -3 regen_source.py            # regen every bytecode bank's asm + C
  py -3 regen_source.py 30 2 3     # regen only the listed banks (after editing their labels)

Writes:  source/asm/bankNN.asm  (VM-asm)   and   source/c/bankNN.c  (decompiled C)
"""
import sys, subprocess
from pathlib import Path

REPO = Path(__file__).resolve().parents[1]
KOEI_VM = REPO.parent / "koei-nes" / "tools" / "koei_vm.py"
CODE_BANKS = [0,1,2,3,4,5,6,7,8,9,10,11,12,13,15,17,18,21,30]   # bytecode banks (incl. semi-fixed 30)
ASM = REPO / "source" / "asm"
C   = REPO / "source" / "c"

def regen(bank):
    asm = ASM / f"bank{bank:02d}.asm"
    c   = C   / f"bank{bank:02d}.c"
    subprocess.run([sys.executable, str(KOEI_VM), "disasm", "rot3k2", str(bank), str(asm)],
                   check=True, capture_output=True)
    r = subprocess.run([sys.executable, str(KOEI_VM), "decompile", "rot3k2", str(bank), str(asm), str(c)],
                       check=True, capture_output=True, text=True)
    print(f"  bank {bank:>2}: {r.stdout.strip()}")

def main():
    ASM.mkdir(parents=True, exist_ok=True); C.mkdir(parents=True, exist_ok=True)
    banks = [int(a) for a in sys.argv[1:]] or CODE_BANKS
    print(f"regenerating source/ for {len(banks)} bank(s)...")
    for b in banks:
        regen(b)
    print("done. read from source/c/bankNN.c (do not re-decompile per sub).")

if __name__ == "__main__":
    main()
