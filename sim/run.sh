#!/bin/sh
# Full-system Verilator simulation of NanoSys2 (see tb.sv for what it checks).
#   sim/run.sh nanosys2_roms.bin streams/paperboy.bin   (from the project root; RUNFRAMES=n EVERY=n,
#   EXTRA="+define+GAME_DOWN=n" to pick the n-th game below the first, WORK=dir)
set -e
IMG=$(realpath "${1:?give the image made by tools/mkflash.py}")
STREAM=$(realpath "${2:?give the game's stream (mkflash.py --streams)}")
P=$(pwd); W=${WORK:-$P/sim/work}; mkdir -p "$W"; cd "$W"
cp "$P"/src/menu_text.hex "$P"/src/font0.hex .
cp "$IMG" flash.bin; cp "$STREAM" stream.bin
DEFS="$(sed 's/^/+define+/' "$P/build/defines.txt" | tr '\n' ' ')"
FILES=$(grep -v tang_pll.v "$P/build/files.txt" | sed "s#^#$P/#")
verilator --binary --timing -j 4 -O2 --x-assign 0 --x-initial 0 -Wno-fatal -Wno-lint -Wno-style \
  -Wno-MULTIDRIVEN -Wno-UNOPTFLAT -Wno-PINMISSING -Wno-TIMESCALEMOD --top-module tb -I"$P" $DEFS \
  +define+EVERY=${EVERY:-10} +define+RUNFRAMES=${RUNFRAMES:-20} $EXTRA \
  "$P/sim/tb.sv" "$P/sim/sdram_model.v" "$P/sim/gowin_stubs.v" "$P/sim/tang_pll_sim.v" \
  $FILES -CFLAGS "-O2" -o vtb > build.log 2>&1 || { tail -40 build.log; exit 1; }
./obj_dir/vtb
