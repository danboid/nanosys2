#!/bin/sh
# TMS5220 check: src/tms5220_tang.v against a GHDL *simulation* of the original VHDL.
# Both get the same stimulus (gen_stim.py: Speak External + LPC byte streams, status reads,
# resets, applied on falling clock edges); their output change logs must be identical.
# The VHDL copy wraps the lattice stores to 15 bits (what the synthesised registers do), because
# GHDL's simulator stops on an integer range overflow instead.
#   sim/tms_golden/run.sh [episodes] [seed]      (from the project root; 40 episodes ~ 25 min)
set -e
P=$(pwd); T=$P/sim/tms_golden; W=$T/work; mkdir -p "$W"; cd "$W"
python3 "$T/gen_stim.py" "${1:-40}" "${2:-7}"
python3 - "$P/rtl/lib/vhdl/TMS5220.vhd" <<'PY'
import re, sys
s = open(sys.argv[1]).read()
fn = ("\tfunction w15(i : integer) return integer is\n\tbegin\n"
      "\t\treturn to_integer(signed(to_signed(i, 32)(14 downto 0)));\n\tend function;\n")
s = s.replace("\tsignal spkr_clipped", fn + "\tsignal spkr_clipped", 1)
a = s.index("p_LATFLT : process"); b = s.index("end process;", a)
s = s[:a] + re.sub(r"(m_[ux]\(\s*\d+\)\s*<=\s*)(.+?);", lambda m: m.group(1) + "w15(" + m.group(2) + ");", s[a:b]) + s[b:]
open("TMS5220_golden.vhd", "w").write(s)
PY
ghdl -a --std=08 -frelaxed -fsynopsys TMS5220_golden.vhd "$T/tb_golden.vhd"
ghdl -e --std=08 -frelaxed -fsynopsys tb_golden
verilator --binary -O2 -Wno-fatal -Wno-lint -Wno-style -Wno-TIMESCALEMOD --top-module tb_mine \
    "$T/tb_mine.sv" "$P/src/tms5220_tang.v" "$P/rtl/clocks/sys2_clocks.sv" -o vmine > build.log
./obj_dir/vmine
ghdl -r --std=08 -frelaxed -fsynopsys tb_golden --ieee-asserts=disable
tr a-f A-F < golden.txt > g.txt; tr a-f A-F < mine.txt > m.txt
echo "$(wc -l < g.txt) output changes, $(awk '{print substr($2,3,4)}' g.txt | sort -u | wc -l) distinct speech values"
if cmp -s g.txt m.txt; then echo PASS; else diff g.txt m.txt | head; echo FAIL; fi
