#!/bin/sh
# Audio filter engine (src/sys2_audio_mix_tang.sv) against the core's sys2_audio_mix.
#   sim/run_mix.sh        (from the project root)
set -e
P=$(pwd); W=$P/sim/work_mix; mkdir -p "$W"; cd "$W"
verilator --binary -O2 -Wno-fatal -Wno-lint -Wno-style -Wno-TIMESCALEMOD --top-module tb_mix \
  "$P/sim/tb_mix.sv" "$P/src/sys2_audio_mix_tang.sv" "$P/src/sys2_tang_clocks.sv" "$P/rtl/clocks/sys2_clocks.sv" \
  "$P/rtl/sound/sys2_audio_mix.sv" "$P/rtl/sound/sys2_chanfilt.sv" "$P/rtl/sound/sys2_pole.sv" \
  "$P/rtl/sound/sys2_rcmix.sv" -o vmix > build.log
./obj_dir/vmix
