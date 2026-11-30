#!/bin/sh
# Open-source build for NanoSys2 on the Tang Nano 20K:
#   Yosys (synth_gowin) + nextpnr-himbaechel (Gowin) + Apicula gowin_pack
# Works with native tools or the YoWASP Python packages
# (pip install yowasp-yosys yowasp-nextpnr-himbaechel-gowin apycula==0.35).
# ELAB_ONLY=1 : only check that everything elaborates (a minute or two)
# SYNTH_ONLY=1: stop after synthesis (utilisation.txt)
set -e
PROJ=$(cd "$(dirname "$0")/.." && pwd)
WORK=${WORKDIR:-$PROJ/build/work}
mkdir -p "$WORK"
YOSYS=$(command -v yosys || command -v yowasp-yosys)
NEXTPNR=$(command -v nextpnr-himbaechel || command -v yowasp-nextpnr-himbaechel-gowin)

cp "$PROJ"/src/font0.hex "$PROJ"/src/menu_text.hex "$WORK"/
cp "$PROJ"/rtl/lib/jt51/hdl/*.hex "$WORK"/ 2>/dev/null || true

DEFS="$(sed 's/^/-D/' "$PROJ/build/defines.txt" | tr '\n' ' ') -DTANG_TLVDS"
{
  echo "read_verilog -lib -specify +/gowin/cells_sim.v +/gowin/cells_xtra_gw2a.v"
  while read -r f; do
      [ -n "$f" ] && echo "read_verilog -sv $DEFS -I$PROJ $PROJ/$f"
  done < "$PROJ/build/files.txt"
  echo "hierarchy -check -top nanosys2"
  # the MiSTer core pins its RAMs to Quartus M10K with ramstyle; let Yosys choose
  echo "attrmap -remove ramstyle"
  echo "synth_gowin -family gw2a ${WIDELUT--nowidelut} -top nanosys2 -json nanosys2.json"
  echo "tee -o utilisation.txt stat"
} > "$WORK/synth.ys"

cd "$WORK"
if [ -n "$ELAB_ONLY" ]; then
    sed -n '/^hierarchy/q;p' synth.ys > elab.ys; echo "hierarchy -check -top nanosys2" >> elab.ys
    "$YOSYS" -q -l elab.log elab.ys && echo "elaboration OK"; exit
fi
"$YOSYS" -q -l synth.log synth.ys
[ -n "$SYNTH_ONLY" ] && exit
"$NEXTPNR" --json nanosys2.json --write pnr.json \
    --device GW2AR-LV18QN88C8/I7 --vopt family=GW2A-18C \
    --vopt cst="$PROJ/src/tangnano20k_oss.cst" --freq 33 \
    --placer-heap-beta 0.99 --placer-heap-cell-placement-timeout ${PLACE_TIMEOUT:-32} --seed "${SEED:-2}" -l pnr.log || true
grep -q "Program finished normally" pnr.log || { echo "place and route failed, see $WORK/pnr.log (try another SEED=)"; exit 1; }
# UzeTang's wrapper: keeps I/O bank 5 (HDMI + SNES pads) at 3.3 V and sets the pad data inputs
# as the Gowin IDE does (see NanoDeco's README, "SNES pads and the open-source flow").
python3 "$PROJ/tools/gowin_pack_bank33.py" -d GW2A-18C --mspi_as_gpio --sspi_as_gpio -o nanosys2.fs pnr.json
echo "bitstream: $WORK/nanosys2.fs"
