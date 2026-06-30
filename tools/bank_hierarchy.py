import re, sys
from pathlib import Path
SRC=Path(r"C:\Users\Chris.Isaacson\rot3k2-decompiler\source")
CODE=[0,1,2,3,4,5,6,7,8,9,10,11,12,13,15,17,18,21,30]
AT8000={1,8,13,15,17,18}
def win(b): return 0x8000 if b in AT8000 else (0xC000 if b==30 else 0xA000)

# sizes from asm sub count
size={}
for b in CODE:
    t=(SRC/"asm"/f"bank{b:02d}.asm").read_text(encoding="utf-8")
    size[b]=len(re.findall(r';\s*sub\s+\$',t))

# syscall(2) cross-app edges: vm_syscall(2, idx, BANK,...) -> target bank = BANK&31
sysc_edges={}   # caller -> set(target banks) ; 'var' for dynamic
call_abs={}     # caller -> Counter of (window-region) for CALL_abs targets
for b in CODE:
    c=(SRC/"c"/f"bank{b:02d}.c").read_text(encoding="utf-8")
    tgts=set()
    for m in re.finditer(r'vm_syscall\(2,\s*\d+,\s*(\d+)', c):
        tgts.add(int(m.group(1))&31)
    if re.search(r'vm_syscall\(2,\s*\d+,\s*[^0-9]', c): tgts.add('var')
    # call_in_bank(window, bankval, addr, ...) = the general cross-bank call. Only the still-RAW form
    # survives in the C (calls to already-named banks render as the target name), so this reveals the
    # frontier: which not-yet-named banks each bank still calls. Constant-bank static edges only.
    for m in re.finditer(r'call_in_bank\(\s*\d+,\s*(\d+)', c):
        tgts.add(int(m.group(1))&31)
    if re.search(r'call_in_bank\(\s*\d+,\s*[^0-9]', c): tgts.add('var')
    if tgts: sysc_edges[b]=tgts
    # CALL_abs cross-window from asm
    a=(SRC/"asm"/f"bank{b:02d}.asm").read_text(encoding="utf-8")
    reg={'own':0,'$8000lib':0,'$A000app':0,'$C000shared':0}
    ownw=win(b)
    for m in re.finditer(r'CALL_abs[a-z0-9_]*\s+\$([0-9A-Fa-f]{4})', a):
        t=int(m.group(1),16)
        if t>=0xC000: reg['$C000shared']+=1
        elif 0x8000<=t<=0x9FFF: reg['own' if ownw==0x8000 else '$8000lib']+=1
        elif 0xA000<=t<=0xBFFF: reg['own' if ownw==0xA000 else '$A000app']+=1
    call_abs[b]=reg

print("BANK  win    size  syscall2->app     CALL_abs(own/lib$8/app$A/shared$C)")
for b in CODE:
    e=sysc_edges.get(b,set())
    es=",".join(str(x) for x in sorted(e,key=str)) if e else "-"
    r=call_abs[b]
    print(f" {b:>3}  ${win(b):04X}  {size[b]:>3}   {es:<14}  {r['own']}/{r['$8000lib']}/{r['$A000app']}/{r['$C000shared']}")

print("\nExplicit cross-app edges (syscall2, caller -> target app bank):")
for b,e in sysc_edges.items():
    print(f"  bank {b} -> {sorted(x for x in e if x!='var')}" + ("  (+dynamic)" if 'var' in e else ""))
