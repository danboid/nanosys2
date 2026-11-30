#!/bin/sh
# Regenerate rtl/lib/vhdl_v/{T65,POKEY}.v from the original VHDL in rtl/lib/vhdl with GHDL
# (tested with GHDL 4.1). Run from the project root.
#   * `break` (an internal T65 signal) is a SystemVerilog keyword: renamed brk_w
#   * GHDL 4.1 emits a duplicate declaration and a self-assignment in T65; both are dropped
# The TMS5220 is NOT converted this way: GHDL 4.1's synthesis turns its variable
# shift_right(signed) into a logical shift, which breaks the speech interpolation. It is
# src/tms5220_tang.v instead (see README, "TMS5220").
set -e
O="--std=08 -frelaxed -fsynopsys"
W=$(mktemp -d)
cd "$W"
P=$OLDPWD
ghdl -a $O "$P"/rtl/lib/vhdl/T65/T65_Pack.vhd "$P"/rtl/lib/vhdl/T65/T65_MCode.vhd \
           "$P"/rtl/lib/vhdl/T65/T65_ALU.vhd "$P"/rtl/lib/vhdl/T65/T65.vhd "$P"/rtl/lib/vhdl/POKEY.vhd
for e in T65 POKEY; do
    ghdl synth $O --out=verilog $e > "$P/rtl/lib/vhdl_v/$e.v"
done
cd "$P"; rm -rf "$W"
sed -i 's/\bbreak\b/brk_w/g' rtl/lib/vhdl_v/T65.v
python3 - <<'PY'
import re
for fn in ["rtl/lib/vhdl_v/T65.v", "rtl/lib/vhdl_v/POKEY.v"]:
    out, seen = [], set()
    for l in open(fn).read().split("\n"):
        if re.match(r"\s*module\s+\w+", l): seen = set()
        d = re.match(r"\s*(wire|reg)\s*(\[[^\]]*\])?\s*(\w+)\s*;", l)
        if d:
            if d.group(3) in seen: continue
            seen.add(d.group(3))
        a = re.match(r"\s*assign\s+(\w+)\s*=\s*(\w+)\s*;", l)
        if a and a.group(1) == a.group(2): continue
        out.append(l)
    open(fn, "w").write("\n".join(out))
def hdr(vhd):
    L = open(vhd).read().split("\n")
    s = next(i for i, l in enumerate(L) if re.search(r"Copyright", l))
    e = next(i for i, l in enumerate(L) if i > s and re.search(r"POSSIBILITY OF SUCH DAMAGE", l))
    return "\n".join("//" + l[2:] if l.startswith("--") else "// " + l for l in L[s:e + 1])
for v, vhd in [("rtl/lib/vhdl_v/T65.v", "rtl/lib/vhdl/T65/T65.vhd"), ("rtl/lib/vhdl_v/POKEY.v", "rtl/lib/vhdl/POKEY.vhd")]:
    body = open(v).read()
    open(v, "w").write("// Generated from " + vhd + " by tools/vhdl2v.sh (GHDL 4.1 synthesis), for the open-source\n"
                       "// Yosys flow. The original VHDL, with its full header, is next to it in rtl/lib/vhdl.\n//\n"
                       + hdr(vhd) + "\n\n" + body)
PY
sed -i "s#/\* $P/#/* #g" rtl/lib/vhdl_v/T65.v rtl/lib/vhdl_v/POKEY.v   # relative paths in GHDL's comments
echo "regenerated rtl/lib/vhdl_v/T65.v and POKEY.v"
