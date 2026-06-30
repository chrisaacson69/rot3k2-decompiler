#!/usr/bin/env python3
"""strdump.py <bank> <base_hex> <addr_hex> [n] - hex+ASCII dump of a paged bank's data (for string decode)."""
import sys
from pathlib import Path
ROM = Path(r"C:\Users\Chris.Isaacson\rot3k2-decompiler\Romance of the Three Kingdoms II (USA).nes").read_bytes()
bank=int(sys.argv[1]); base=int(sys.argv[2],16); addr=int(sys.argv[3],16); n=int(sys.argv[4]) if len(sys.argv)>4 else 64
off=0x10+bank*0x2000+(addr-base)
b=ROM[off:off+n]
# hex
for i in range(0,len(b),16):
    row=b[i:i+16]
    hx=" ".join(f"{x:02X}" for x in row)
    asc="".join(chr(x) if 32<=x<127 else "." for x in row)
    print(f"{addr+i:04X}: {hx:<48} {asc}")
