#!/usr/bin/env python3
"""
native_bytecode_called.py - name the FIXED-REGION natives that the VM CALL opcode invokes from bytecode.

native_floor.py traced native JSR call-graphs + VM handler tables; it cannot see the helpers that are
reached only via the VM CALL_abs opcode (record accessors, math/clamp, string buffer). Those are the
most-used routines in the bytecode (e.g. $D7C5 ~150x). This seeds the SAME NA2-oracle signature match
with the fixed-region ($C000-$FFFF) addresses that the decompiled C still calls as sub_XXXX, then
recursive-descends to catch their callees, and proposes canonical names (inherit NA2 >=.70).

Usage:
  py -3 native_bytecode_called.py          # ranked table
  py -3 native_bytecode_called.py --toml    # emit [prg.bank31] additions for >=.70 + READ-list for <.70
"""
import sys, re, glob, os
sys.path.insert(0, os.path.dirname(__file__))
import native_floor as NF
import handler_match as H

ROOT = r"C:\Users\Chris.Isaacson\rot3k2-decompiler"
CDIR = os.path.join(ROOT, "source", "c")

def fixed_region_seeds():
    """Every $C000-$FFFF sub_XXXX the decompiled C still references but the toml doesn't name."""
    toml = open(NF.ROT_TOML, encoding="utf-8").read()
    named = set(int(m, 16) for m in re.findall(r'"0x([0-9A-Fa-f]+)"', toml))
    seeds = set()
    for f in glob.glob(os.path.join(CDIR, "*.c")):
        for a in re.findall(r'\bsub_([0-9A-Fa-f]{4})\b', open(f, encoding="utf-8").read()):
            ai = int(a, 16)
            if 0xC000 <= ai <= 0xFFFF and ai not in named:
                seeds.add(ai)
    return seeds, named

def main():
    rk = NF.bank15 if False else __import__("handler_match").bank15(NF.ROT_ROM)
    seeds, named = fixed_region_seeds()
    subs = NF.reach_from(rk, seeds)                      # expand to callees
    subs = sorted(a for a in subs if not NF.is_bytecode_stub(rk, a))
    _na, na_names, na_sig = NF.na2_oracle()
    rows = []
    for a in subs:
        if a in named:                                  # already named (a callee we already know)
            continue
        sig = H.signature(rk, a)
        if len(sig) < 3:
            rows.append((a, 0.0, None, len(sig))); continue
        na_a, sc = NF.best_match(sig, na_sig)
        rows.append((a, sc, na_a, len(sig)))

    if "--toml" in sys.argv:
        print("# --- fixed-region natives CALLed from bytecode (native_bytecode_called.py; oracle=NA2) ---")
        seen = {}
        readlist = []
        for a, sc, na_a, ln in sorted(rows):
            nm = na_names.get(na_a) if na_a else None
            if sc >= 0.70 and nm:
                key = nm if nm not in seen else f"{nm}_{a:04x}"; seen[nm] = 1
                tag = "==" if sc >= 0.90 else "~"
                print(f'"0x{a:04X}" = {{ name = "{key}", comment = "{tag} NA2 {nm} (${na_a:04X}) {sc:.2f} bytecode-called native" }}')
            else:
                readlist.append((a, sc, na_names.get(na_a, "-") if na_a else "-", ln))
        print(f"\n# READ-list (<.70 or thunk): {len(readlist)}")
        for a, sc, best, ln in readlist:
            print(f'#   ${a:04X}  len{ln}  bestNA2={best} {sc:.2f}')
        return

    print(f"seeds={len(seeds)} reached={len(subs)}")
    print(f"{'addr':>6} {'len':>4} {'NA2':>6} {'score':>6}  name")
    print("-"*70)
    sh=nr=sp=0
    for a, sc, na_a, ln in sorted(rows, key=lambda r:-r[1]):
        nm = na_names.get(na_a, "-") if na_a else "-"
        tag = "==" if sc>=.90 else ("~ " if sc>=.70 else "!!")
        if sc>=.90: sh+=1
        elif sc>=.70: nr+=1
        else: sp+=1
        print(f"${a:04X} {ln:>4} {('$%04x'%na_a) if na_a else '  -  ':>6} {sc:>6.2f}  {tag} {nm}")
    print("-"*70)
    print(f"SHARED>=.90: {sh}   NEAR.70-.90: {nr}   SPECIFIC<.70: {sp}")

if __name__ == "__main__":
    main()
