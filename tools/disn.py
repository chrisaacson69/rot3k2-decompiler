#!/usr/bin/env python3
"""disn.py <bank> <base_hex> <addr_hex> [count] [more addrs...] - disasm in-bank 6502 natives
of a PAGED bytecode bank at the correct window base ($A000 for app banks, $8000 for $8000-libs)."""
import sys, os
sys.path.insert(0, r"C:\Users\Chris.Isaacson\koei-nes\tools")
import disasm6502 as D
from pathlib import Path
ROM = Path(r"C:\Users\Chris.Isaacson\rot3k2-decompiler\Romance of the Three Kingdoms II (USA).nes").read_bytes()
bank = int(sys.argv[1]); base = int(sys.argv[2], 16)
i = 3
while i < len(sys.argv):
    addr = int(sys.argv[i], 16); i += 1
    count = 64
    if i < len(sys.argv) and not sys.argv[i].startswith("0x") and len(sys.argv[i]) <= 3:
        count = int(sys.argv[i]); i += 1
    print(f"===== bank {bank} ${addr:04X} =====")
    sys.stdout.write(D.render(ROM, bank, base, start=addr, stop=addr+count))
