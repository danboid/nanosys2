# NanoSys2

NanoSys2 is a port of RetroShrimp's
[Atari System 2 MiSTer core](https://github.com/MiSTer-devel/Arcade-AtariSystem2_MiSTer)
to the Sipeed Tang Nano 20K, playing **Paperboy**, **720 Degrees**, **APB**,
**Super Sprint** and **Championship Sprint**. It uses the board layer of
[NanoDeco](https://github.com/danboid/nanodeco): the same SNES controller pins,
the same menu, ROMs loaded from the on-board SPI flash, and HDMI output with sound,
the on-board speaker amplifier, and the UzeTang Board's RCA audio jacks and USER button.

NanoSys2 uses the integrated flash memory of the Nano so no micro SD card is required.

<img src="Paperboy-cab.jpg" alt="Paperboy cabinet" />

The Paperboy arcade PCB:

<img src="Paperboy-pcb.jpg" alt="Paperboy PCB" />

## Quick start

You need Python 3, [openFPGALoader](https://github.com/trabucayre/openFPGALoader)
and your own MAME zips: `paperboy.zip`, `720.zip`, `apb.zip`, `ssprint.zip`,
`csprint.zip` (the sets the MiSTer core's MRAs describe; checked against the
MRAs' names and CRCs). Any you don't have are simply left out of the menu.

1. **Make the ROM image.** `tools/mkflash.py` assembles, for each game, the same
   download stream the MiSTer core gets from its MRA (`tools/mra/`, including the
   factory EEPROMs), run-length codes it (most of a System 2 stream is padding) and
   chains the games one after another:

   ```sh
   python3 tools/mkflash.py --romdir /path/to/folder/with/the/zips
   ```

   All five games take 4.8 MB. DIP switch options: `--coins 1c1c|2c1c|3c1c|4c1c|free`
   (all games; default 1 coin, 1 credit), and for Paperboy `--lives 4|3|5|demo`,
   `--bonus 15000|10000|20000|none`, `--difficulty medium-hard|easy|medium|hard`.
   The other games get MAME's default game switches. `--games paperboy,720` builds
   an image with only the games you list.

2. **Write the ROM image** to the flash at 0x100000 (this moved: the Paperboy-only
   version used 0x300000):

   ```sh
   openFPGALoader -b tangnano20k --external-flash -o 0x100000 nanosys2_roms.bin
   ```
   
   If you're running an older version of openFPGALoader (eg Debian 12's package)
   then you may need to omit the `-b tangnano20k` parameter.

3. **Write the bitstream** (`prebuilt/nanosys2.fs`, or `build/work/nanosys2.fs` after a build):

   ```sh
   openFPGALoader -b tangnano20k -f nanosys2.fs
   ```

The menu lists the games it finds. UP/DOWN choose, A or START loads (about 2.5
seconds). SELECT + START held for 2 seconds, or the UzeTang Board's USER button
(or S1 on the Tang), returns to the menu.

## Controls

nanosys2 has been tested using a [SNES controller connector wired to a Nano on a breadboard](https://github.com/nand2mario/snestang/blob/main/doc/installation.md).

It is intended to be run using a [UzeTang PCB](https://github.com/danboid/UzeTang/tree/main/PCB), currently in testing.

On every game: SELECT = coin, L + R held = the board's self-test switch,
SELECT + START for 2 s, or the USER button = back to the menu.

Paperboy, 720 and APB have one set of controls (players take turns), so both
pads drive it. On the Sprints each pad drives its own car (Super Sprint's third
car is not connected).

| SNES | Paperboy | 720 Degrees | APB | Super / Championship Sprint |
|---|---|---|---|---|
| D-pad | LEFT/RIGHT steer, UP/DOWN speed | the joystick (8 directions) | LEFT/RIGHT steer, UP gas | LEFT/RIGHT steer, UP gas |
| B | throw left (also starts) | kick (also starts) | gas | gas |
| Y | throw left | kick | gas | |
| A | throw right (also starts) | jump | fire | gas |
| X | throw right | jump | siren (also starts) | |
| START | throw right / start | kick / start | siren / start | start |

The steering wheels (APB, Sprints) turn at a steady rate while LEFT or RIGHT is
held, and 720's joystick is turned into the rotation the cabinet's stick would
make, both with the MiSTer core's own logic and default rates.

On Paperboy's "Turn handlebar to choose route" screen, each tap of LEFT or RIGHT
moves the highlight one route, and it stays there when you let go; press B to
start. See "Handlebar calibration" below.

**APB is a vertical game** and is shown unrotated: turn the screen 90° to the
left (anticlockwise) to play it. Rotating it in the FPGA needs a frame buffer in
SDRAM, which this version doesn't have.

## Hardware

Pins are NanoDeco's: SNES pad 1 strobe 28, clock 27, data 25; pad 2 strobe 29,
clock 26, data 30; HDMI on the on-board connector; MAX98357A amplifier PA_EN 51,
DIN 54, WS 55, BCK 56; LEDs 15-20. UzeTang Board: RCA audio left 52 and right
53 (a first-order sigma-delta DAC carrying the same mono mix on both, as in
NanoDeco), USER button 72; the Tang's S1 button (88) also returns to the menu.
Both pads' strobe and clock pins carry the same signals (one scanner reads both
pads).

Flash layout: bitstream at 0 (under 1 MB), game images from 0x100000. Each image
starts on a 4 KB boundary; see `src/flash_loader.v` for the format.

## Status LEDs

The six LEDs next to the USB connector, numbered from pin 15:

| LED | On means |
|---|---|
| 0 | loading from flash |
| 1 | game running |
| 2 | blinks (every 32 frames) while the game runs |
| 3 | the T-11 fetched program code in the last frame |
| 4 | the last frame had a non-black pixel |
| 5 | the sound 6502 fetched program code in the last frame |

## How it differs from the MiSTer core

The game logic is the MiSTer core's RTL (`rtl/`). `src/nanosys2.sv` replaces its
MiSTer glue (`atarisys2.sv`). The GW2AR-18 has a third of the Cyclone V's logic
and less than a fifth of its block RAM, so:

* **Game descriptor from flash.** On MiSTer each game's MRA passes its game id,
  slapstic type and flags to the core. Here they are in each image's header
  (`tools/mkflash.py`), and the menu loads whichever image you pick.
* **Both CPU programs in SDRAM.** The T-11's program goes through the core's own
  instruction cache (`sys2_cpu_icache`, the path the MiSTer core uses for
  720 and APB). Paperboy's and the Sprints' MAME ROM regions mirror banked ROMs
  into several windows, but the download stream stores each once. The MiSTer
  core folds the mirrors in its block-RAM ROM; here the same per-game fold is
  applied in front of the cache. The
  6502's 48 KB program, which is in block RAM on MiSTer, reads through a second,
  smaller cache (`src/sys2_audio_rom_sdram.sv`). Both caches share the
  arbiter's client 0 (`src/sys2_c0_share.sv`).
* **One copy of each video RAM.** The MiSTer core keeps two or three copies of
  each RAM, because Quartus infers M10K blocks as simple dual-port. Here each RAM
  is a single true dual-port block RAM (`rtl/mem/sys2_dpram.sv`, rewritten). The
  renderer's own playfield-map port is not built, because with the SDRAM tile
  path it doesn't use the data.
* **Clocks.** System clock 32.4 MHz (27 MHz × 6/5) instead of 32 MHz. Every chip
  enable is still an exact fraction of the real crystal (`src/sys2_tang_clocks.sv`,
  and the TMS5220 rates through `build/defines.txt`).
* **Video.** The pixel enable is 1664/3375 of the system clock (15.97 MHz instead
  of 16 MHz), so one 640×416 arcade frame lasts exactly one 640×480 HDMI frame:
  60.000 Hz instead of 60.096 Hz. The game runs 0.16% slower, but no frame
  buffer is needed. The 512×384 picture is scaled 5:4 both ways to fill 640×480.
  An 8-line buffer sits between the two. The HDMI timing is aligned once to the
  arcade frame; the slack is just over one arcade line each side, and simulation
  checks it on every output line.
* **Sound.**
  * The analog filter chain (`sys2_audio_mix`: per-chip preamp, DC block, 0x187a
    gain and output pole, then the 12 kHz low-pass and DC block) is computed by one
    time-shared multiply-accumulate engine (`src/sys2_audio_mix_tang.sv`). It is
    bit-exact with the original, one sample (0.56 µs) later (`sim/tb_mix.sv`).
  * The TMS5220 is `src/tms5220_tang.v`, a Verilog transliteration of the core's
    VHDL. Its 128-bit FIFO and lattice registers are in LUT RAM instead of
    flip-flops and wide multiplexers. It matches a GHDL simulation of the original
    VHDL output for output (`sim/tms_golden`).
  * jt51's long shift registers are RAM delay lines (`rtl/lib/jt51/hdl/jt51_sh.v`),
    checked against the original in simulation.
* **VHDL parts.** The T65 6502 and POKEY are VHDL. For the open-source flow they
  are converted to Verilog with GHDL (`tools/vhdl2v.sh`, output in
  `rtl/lib/vhdl_v`). The TMS5220 is not converted that way: GHDL 4.1's synthesis
  turns its variable `shift_right` of a `signed` into a *logical* shift, which
  corrupts the speech parameter interpolation. That is why it was rewritten.
* **Handlebar calibration.** Paperboy learns the handlebar's range: it keeps min/max
  readings for steering and speed in work RAM (0x0AE0/0x0AE1 and 0x0ADE/0x0ADF),
  widens them to any reading outside them, and narrows both by one count every 240
  reads. The steering position is 32 × (x − min) / (max − min). The EEPROM image
  from the MiSTer MRA starts the steering range at zero width (7F..7F), and with no
  input any range shrinks back to zero width within about 8 minutes. Until the pad
  had been pushed both ways, the position was noise, and the route-selection
  highlight and its speech flapped between routes. A D-pad only ever reads 0x00,
  0x80 or 0xFF, so `src/nanosys2.sv` makes every T-11 write to those two words store
  0x00/0xFF. Idle is then always mid-range, and the route screen steps one route per
  tap. In game nothing changes: the D-pad already pushed the range to 0x00–0xFF the
  first time you steered each way. Checked in MAME 0.264 with the same override, and
  in this port's simulation with the real ROMs.
* **No EEPROM saving.** The factory EEPROM image is loaded with the ROMs, so high
  scores and option changes made in the game's self-test are lost at power-off or
  when you return to the menu. The image carries the MRA's corrected handlebar
  calibration.
* **No OSD.** The DIP switches are set in the flash image (`mkflash.py` options).
  The steering and CRT options of the MiSTer OSD don't apply; the steering uses
  the OSD's defaults. APB is not rotated (see "Controls").
* **Palette.** The colour × intensity products are packed two to an 18x18
  multiplier (`rtl/video/sys2_palette.sv`). Synthesis had put them on the GW2A's
  MULT9X9 DSP mode, the only use of that mode in the design, and on the board
  colours that differ only in intensity came out the same, e.g. Paperboy's fire
  hydrants were one flat red, while the simulation showed both shades. The
  18x18 mode is the one the sound chips already use successfully.
* **Sprint EEPROMs.** Older MAME `ssprint.zip`/`csprint.zip` sets lack the
  `*-eeprom.bin` file the MRAs ask for. `mkflash.py` then uses a blank EEPROM: the
  game runs, but its high-score table shows junk (MAME does the same with a blank
  EEPROM). A zip from a newer MAME set, which has the file, avoids this.
* Small things: there is no analog CRT output, and the speaker and both RCA jacks get the mono
  sum of the stereo mix.

### Changes to the core's own files

`rtl/` is the MiSTer core's tree (with its VHDL moved to `rtl/lib/vhdl`);
`build/files.txt` lists the files the Tang build uses. Changed files:

| File | Change |
|---|---|
| `mem/sys2_dpram.sv` | rewritten: one true dual-port copy per RAM (above) |
| `mem/sys2_cpu_icache.sv` | data array in its own reset-free block (maps to one block RAM); `valid_q` packed; tags in block RAM, read synchronously (`TAG_STYLE`) |
| `video/sys2_pf_linebuf.sv` | the two line buffers, and the two attribute buffers, as halves of one block RAM each |
| `rom/sys2_char_rom.sv` | size from `SYS2_CHAR_BYTES` (16 KiB, the family's size) |
| `video/sys2_palette.sv` | products packed onto 18x18 multipliers (see "Palette" above) |
| `sound/sys2_sound_bus.sv` | TMS5220/LETA enable fractions from macros; new `audio_rom_sel` output |
| `main/sys2_main_bus.sv`, `adc/adc0809.sv` | ADC channel ports packed into 64 bits (Yosys does not take unpacked array ports) |
| `lib/jt51/hdl/jt51_sh.v` | long shift registers as RAM delay lines (above) |
| `lib/jt51/hdl/jt51_pg.v` | phase-increment table as a block-RAM ROM (`jt51_phinc_init.vh`), checked bit for bit against the original |
| `lib/vhdl_v/POKEY.v`, `lib/vhdl/POKEY.vhd` | ALLPOT returns the DIP switches whenever the chip is out of reset, as MAME does; before, it read 0 once a pot scan had finished, and 720 saw every switch off (2 credits a game) |
| `sound/sys2_quad_gen.sv`, `sys2_stick_angle.sv`, `sys2_analog_spin.sv` | not used: D-pad versions in `src/sys2_dpad_controls.sv` |
| `mem/sys2_sdram_loader_writer.sv` and others | Verilator `PROCASSINIT` lint pragmas removed (Verilator 5.020 rejects them) |

## Resource use

Open-source flow (`build/build_oss.sh`), nextpnr's report:

| Resource | Used | Available | Use |
|---|---|---|---|
| LUT4 positions (logic, plus those taken by ALUs and LUT RAM) | 17,092 | 20,736 | 82% |
| of which ALU (carry chain) cells | 4,934 | | |
| Flip-flops | 6,861 | 15,552 | 44% |
| LUT RAM (RAM16SDP4) | 57 | 648 | 9% |
| Block RAM | 46 | 46 | 100% |
| Multipliers 18x18 / 9x9 | 15 / 0 | 48 / 96 | |
| PLLs | 2 | 2 | |

Timing (nextpnr, every clock constrained to 33 MHz):

| Clock | Needs | Achieves |
|---|---|---|
| system (game, SDRAM) | 32.4 MHz | 70.4 MHz |
| HDMI pixel | 25.2 MHz | 124.3 MHz |

The prebuilt bitstream used placer seed 2. Adding the four games took the design
to 91% and nextpnr could not place it (it manages about 82%). Getting it back
took: D-pad versions of the core's analog-stick helpers (`src/sys2_dpad_controls.sv`,
checked cycle for cycle against the originals with D-pad inputs), the instruction
caches' tags and the playfield attribute buffer in block RAM instead of LUT RAM
(each LUT RAM cell blocks 8 LUT positions), and YM2151's phase-increment table
in block RAM.

All 46 block RAMs are in use: video and T-11 work RAM, jt51's delay lines and
phase table, the 16 KB character ROM, the HDMI and sprite/playfield line buffers,
sound RAM and EEPROM, the two caches with their tags, and the menu text and font.

## Building

Open-source flow, with native tools or the YoWASP Python packages:

```sh
pip install yowasp-yosys==0.71.0.0.post1285 yowasp-nextpnr-himbaechel-gowin   # Yosys 0.72 crashes on this design
pip install --no-deps apycula==0.35       # for tools/gowin_pack_bank33.py (NanoDeco/UzeTang)
build/build_oss.sh                        # -> build/work/nanosys2.fs
```

`ELAB_ONLY=1` checks that the sources elaborate, and `SYNTH_ONLY=1` stops after
synthesis. Use `SEED=n` to try another placer seed if placement fails. With the
WebAssembly tools, synthesis takes about 25 minutes and place-and-route about
25 minutes per seed.

`build/gowin.tcl` is a Gowin EDA script, **untested**. It uses
`src/tangnano20k.cst` (ELVDS HDMI buffers, as NanoDeco).

## Simulation

All benches use Verilator 5 (tested with 5.020).

* `sim/run.sh nanosys2_roms.bin streams/paperboy.bin` runs the whole design: power-up,
  the menu's walk through the flash, START, flash load into an SDRAM model, then
  the game. The second file is the game's decoded download stream
  (`mkflash.py --streams streams` writes one per game). It checks every SDRAM word
  of the image, every T-11 and 6502 program fetch against the image, the HDMI
  alignment, and the line buffer on every output line. It also writes frames as
  PPM files. `EXTRA="+define+GAME_DOWN=n"` picks the n-th game below Paperboy.
* With your ROMs, `EXTRA="+define+PB_SCRIPT +define+COIN_AT=400 +define+START_AT=640"
  RUNFRAMES=1150 EVERY=30 sim/run.sh ...` plays a scripted credit: coin, B to start
  (`START_BTN=n` for another pad bit, `HOLD_BTN=n` to hold one afterwards,
  `COIN2_AT` for a second coin). It logs IN0 reads, sound commands, the speech
  chip's utterances and writes a frame every 30 frames. `SND_TEST` instead feeds
  a list of sound commands straight to the sound board, for comparison with MAME.
* `sim/tb_mix.sv`: the audio filter engine against the core's `sys2_audio_mix`.
* `sim/tms_golden/run.sh`: the TMS5220 against a GHDL *simulation* of the
  original VHDL. Both get the same random stream of commands, LPC data, status
  reads and resets, and their output change logs must match exactly.

## Credits and licences

* Atari System 2 core: RetroShrimp, GPL-2.0-or-later (core RTL) / GPL-3.0-or-later
  as a whole. See the MiSTer core's README for its full credits (DEC T-11 core,
  slapstic, video, LETA, audio chain). Tang Nano 20K port by Dan MacDonald.
* NanoDeco Tang Nano 20K board layer (flash loader, menu, video/HDMI structure,
  pin-out, PLL setup, bitstream packer wrapper): Dan MacDonald, GPL-3.0.
* From [UzeTang](https://github.com/danboid/UzeTang), GPL-3.0: `hdmi_lite.v`,
  the SNES pad scanner (`snes_pad.v`, and `snes_pad2.v` derived from it),
  `tools/gowin_pack_bank33.py`.
* jt51 (YM2151): Jose Tejada (Jotego), GPL-3.0-or-later.
* TMS5220: d18c7db, GPL-3.0-or-later, as corrected by the System 2 core;
  `src/tms5220_tang.v` is derived from it.
* T65 6502: Copyright (c) 2002...2015 Daniel Wallner, Mike Johnson, Wolfgang
  Scherr, Morten Leikvoll. POKEY: Copyright (c) MikeJ, May 2004. Both are
  BSD-style. Redistribution in source and synthesised forms is permitted provided
  their copyright notice, conditions and disclaimer are kept; the full text is in
  `rtl/lib/vhdl/T65/T65.vhd` and `rtl/lib/vhdl/POKEY.vhd`, and at the top of the
  converted files in `rtl/lib/vhdl_v`.
* `tools/mra/*.mra`: from the MiSTer core's releases. `tools/mra2rom.py`: from
  NanoDeco.
* Everything else in this repository: GPL-3.0-or-later. The combined work is
  GPL-3.0-or-later (see `LICENSE`).
