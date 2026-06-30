#!/usr/bin/env python3
"""extract_strings.py - provenance+oracle string walk. For each bytecode bank, take the string-address
args referenced in its decompiled C, decode the NUL-terminated ASCII from the bank's OWN 8K window, and
emit `msg_<slug>` toml lines for the ones that decode cleanly. Addresses outside the bank's own window
(the $A000 strings that $8000-libs read from a data bank) are reported as DEFERRED.
Usage: py -3 extract_strings.py            # report
       py -3 extract_strings.py --toml      # emit per-bank [prg.bankN] msg_ lines
"""
import sys, re, glob, os
from pathlib import Path
ROOT=r"C:\Users\Chris.Isaacson\rot3k2-decompiler"
ROM=Path(os.path.join(ROOT,"Romance of the Three Kingdoms II (USA).nes")).read_bytes()
LIBS={1,8,13,15,17,18}                      # $8000-window banks; others are $A000
toml=open(os.path.join(ROOT,"mesen-labels.toml"),encoding="utf-8").read()
named=set(int(m,16) for m in re.findall(r'"0x([0-9A-Fa-f]+)"',toml))

def base_of(b): return 0x8000 if b in LIBS else 0xA000

def decode(bank, addr):
    """decode a NUL-terminated string from `bank`'s 8K at CPU `addr`; return (text, rawlen) or None."""
    base=base_of(bank)
    if not (base<=addr<base+0x2000): return None
    off=0x10+bank*0x2000+(addr-base)
    out=bytearray(); i=off
    while i<off+0x2000 and len(out)<80:
        c=ROM[i]
        if c==0: break
        out.append(c); i+=1
    raw=bytes(out)
    if len(raw)<3: return None
    printable=sum(1 for x in raw if 32<=x<127 or x==0x0A)
    alpha=sum(1 for x in raw if 65<=x<91 or 97<=x<123)        # A-Z a-z
    digit=sum(1 for x in raw if 48<=x<58)
    # real text = mostly printable, letter-dominant, not a digit/tile table
    if printable < 0.9*len(raw): return None
    if alpha < 0.40*len(raw): return None
    if digit > alpha: return None
    txt="".join(chr(x) if 32<=x<127 else ("\\n" if x==0x0A else ".") for x in raw)
    if not re.search(r'[A-Za-z]{3}', txt): return None         # needs a 3-letter run (a word)
    if len(raw)>10 and 0x20 not in raw and 0x0A not in raw: return None  # long no-space run = tile/char table
    return txt, len(raw)+1

def slug(txt):
    t=re.sub(r'\\n',' ',txt); t=re.sub(r'%[0-9]*[ds]','',t)
    t=re.sub(r'[^A-Za-z0-9 ]',' ',t).strip().lower()
    words=[w for w in t.split() if w][:5]
    s="_".join(words) or "blank"
    return s[:40]

STRFN=r'(?:read_button_p0|draw_fmt|draw_fmt_mode1|draw_fmt_mode1_c69d|menu_grid_select|set_cursor_clamped_cbe0|draw_banked_msg_string|draw_record_icon|prompt_number_input)\b'
def main():
    emit="--toml" in sys.argv
    per_bank={}; deferred=0; total=0
    for f in sorted(glob.glob(os.path.join(ROOT,"source","c","bank*.c"))):
        bank=int(re.search(r'bank(\d+)\.c',f).group(1))
        if bank in (30,31): continue
        txt=open(f,encoding="utf-8").read()
        addrs=set()
        # PROVENANCE: only addresses passed to a string-drawing function (1st hex arg, or strcat/cpy src)
        for m in re.finditer(r'\b(?:read_button_p0|draw_fmt|draw_fmt_mode1|draw_fmt_mode1_c69d|menu_grid_select|set_cursor_clamped_cbe0|draw_banked_msg_string|prompt_msg_confirm)\(\s*(?:[^,;()]*,\s*)?0x([0-9A-Fa-f]{4})',txt):
            addrs.add(int(m.group(1),16))
        for m in re.finditer(r'\bsub_E15[7F]\([^,;]*,\s*0x([0-9A-Fa-f]{4})',txt):   # strcat/strcpy src
            addrs.add(int(m.group(1),16))
        for a in sorted(addrs):
            if a in named: continue
            d=decode(bank,a)
            if not d:
                if not (base_of(bank)<=a<base_of(bank)+0x2000):
                    deferred+=1
                    if "--deferred" in sys.argv: print(f"  bank{bank:>2} ${a:04X}")
                continue
            txt_s,ln=d
            per_bank.setdefault(bank,{})[a]=(slug(txt_s),txt_s)
            total+=1
    if "--apply" in sys.argv:
        p=os.path.join(ROOT,"mesen-labels.toml")
        lines=open(p,encoding="utf-8").read().splitlines()
        # build per-bank insert blocks
        blocks={}
        for bank in per_bank:
            seen={}; bl=["# --- strings (data-walk: provenance=text-fn ref, oracle=decoded ASCII) ---"]
            for a,(sl,tx) in sorted(per_bank[bank].items()):
                nm="msg_"+sl
                if nm in seen: nm=f"{nm}_{a:04x}"
                seen[nm]=1
                cm=tx.replace('"',"'").replace("\\","/")[:70]
                bl.append('"0x%04X" = { name = "%s", comment = "%s" }'%(a,nm,cm))
            blocks[bank]=bl
        out=[]; applied=0
        for ln in lines:
            out.append(ln)
            m=re.match(r'\s*\[prg\.bank(\d+)\]\s*$',ln)
            if m and int(m.group(1)) in blocks:
                out.extend(blocks[int(m.group(1))]); applied+=len(blocks[int(m.group(1))])-1
        open(p,"w",encoding="utf-8").write("\n".join(out)+"\n")
        print(f"applied {applied} string labels across {len(blocks)} banks")
        return
    if emit:
        for bank in sorted(per_bank):
            print(f"\n## [prg.bank{bank}] -- {len(per_bank[bank])} strings")
            seen={}
            for a,(sl,tx) in sorted(per_bank[bank].items()):
                nm="msg_"+sl
                if nm in seen: nm=f"{nm}_{a:04x}"
                seen[nm]=1
                cm=tx.replace('"',"'")[:70]
                print(f'"0x{a:04X}" = {{ name = "{nm}", comment = "{cm}" }}')
        return
    for bank in sorted(per_bank):
        print(f"bank {bank:>2}: {len(per_bank[bank])} strings decoded (sample: "+
              "; ".join(tx[:24] for _,(_,tx) in list(sorted(per_bank[bank].items()))[:3])+")")
    print(f"\nTOTAL strings: {total}   DEFERRED (out-of-window, data-bank): {deferred}")

if __name__=="__main__": main()
