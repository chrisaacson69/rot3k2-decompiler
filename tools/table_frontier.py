#!/usr/bin/env python3
"""table_frontier.py - enumerate DATA-TABLE references in the decompiled C, classify, group by sub.
- JUMP table:  (*(*(word*)((idx<<1)+0xADDR)))(...)   -> function-pointer dispatch
- WORD table:  *(word*)((idx<<1)+0xADDR)              -> pointer/value array
- BYTE table:  *(byte*)((idx)+0xADDR)                 -> rate/lookup array
Reports addr -> (class, banks, refsubs, count). PROVENANCE = the referencing sub names the table.
"""
import re, glob, os
ROOT=r"C:\Users\Chris.Isaacson\rot3k2-decompiler"
toml=open(os.path.join(ROOT,"mesen-labels.toml"),encoding="utf-8").read()
named=set(int(m,16) for m in re.findall(r'"0x([0-9A-Fa-f]+)"',toml))
LIBS={1,8,13,15,17,18}
def base(b): return 0x8000 if b in LIBS else 0xA000
tabs={}  # addr -> {cls,banks:set,subs:set,n}
cur_sub="?"
for f in sorted(glob.glob(os.path.join(ROOT,"source","c","bank*.c"))):
    bank=int(re.search(r'bank(\d+)\.c',f).group(1))
    if bank in (30,31): continue
    for ln in open(f,encoding="utf-8"):
        ms=re.match(r'(?://\s*\$[0-9A-F]+\s+)?word ([a-z_][A-Za-z0-9_]*)\(',ln) or re.match(r'^// \$[0-9A-F]+ ([a-z_][A-Za-z0-9_]*)',ln)
        if ms: cur_sub=ms.group(1); continue
        for m in re.finditer(r'0x([0-9A-Fa-f]{4})',ln):
            a=int(m.group(1),16)
            if a in named: continue
            # classify by surrounding text
            seg=ln[max(0,m.start()-40):m.end()+6]
            if re.search(r'\(\*\(\*\(word\*\)\(\(\(?[^)]*<< 1\) \+ 0x%04x'%a, ln, re.I) or f"))))(" in ln and f"0x{a:04X}" in ln.upper() and "<< 1" in seg:
                cls="JUMP"
            elif re.search(r'<< 1\) \+ 0x%04x'%a, ln, re.I) or re.search(r'0x%04x\)'%a, ln, re.I) and "word" in seg:
                cls="WORD" if "word" in seg.lower() else "BYTE"
            elif re.search(r'\+ 0x%04x\)'%a, ln, re.I):
                cls="BYTE"
            else:
                continue
            # only in-bank window addrs (tables live with their bank) or banked-data addrs
            t=tabs.setdefault(a,{"cls":cls,"banks":set(),"subs":set(),"n":0})
            t["banks"].add(bank); t["subs"].add(cur_sub); t["n"]+=1
            if cls=="JUMP": t["cls"]="JUMP"
# report
js=[(a,t) for a,t in tabs.items() if t["cls"]=="JUMP"]
print(f"=== JUMP tables (dispatch): {len(js)} ===")
for a,t in sorted(js,key=lambda x:-x[1]['n']):
    print(f"  ${a:04X}  x{t['n']}  bank{sorted(t['banks'])}  <- {', '.join(sorted(t['subs'])[:3])}")
others=[(a,t) for a,t in tabs.items() if t["cls"]!="JUMP"]
print(f"\n=== other tables: {len(others)} (top 25 by refs) ===")
for a,t in sorted(others,key=lambda x:-x[1]['n'])[:25]:
    print(f"  ${a:04X}  {t['cls']} x{t['n']}  bank{sorted(t['banks'])}  <- {', '.join(sorted(t['subs'])[:2])}")
