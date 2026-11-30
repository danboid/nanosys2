#!/usr/bin/env python3
"""Build the SPI-flash ROM image for NanoSys2 (Atari System 2) on the Tang Nano 20K.

Point it at the folder with your MAME zips (paperboy.zip, 720.zip, apb.zip, ssprint.zip,
csprint.zip; any that are missing are left out of the menu):

    python3 tools/mkflash.py --romdir ~/mame/roms
    openFPGALoader -b tangnano20k --external-flash -o 0x100000 nanosys2_roms.bin

For each game it assembles the MRA's index-0 download stream (tools/mra/*.mra, the MRAs
shipped with the MiSTer core, including their factory EEPROMs) and stores it run-length
coded, behind the 16-byte header that src/flash_loader.v reads:

    0-3   "SYS2"
    4-7   body length in flash bytes, big endian
    8     coin DIP switch  (6/7A, read by POKEY 1), switch ON = 1
    9     game DIP switch  (5/6A, read by POKEY 2), switch ON = 1
    10    sound volume (0x80)
    11    game id        (MRA descriptor byte 1)
    12    game flags     (MRA descriptor byte 2, bit 0 = TMS5220 fitted)
    13    slapstic type  (MRA descriptor byte 0)
    14-15 zero

Body records (3-byte big-endian word W, n = W & 0x7fffff): W bit 23 clear -> n stream bytes
follow; set -> one byte follows, repeated n times; n = 0 ends the image. Images are chained:
each starts on the first 4 KiB boundary after the previous one.

DIP switches (byte = { sw1 .. sw8 }, MSB first):
  --coins   1c1c (default), 2c1c, 3c1c, 4c1c, free      (all games)
  Paperboy only (TM-275 table 1-3):
  --lives   4 (default), 3, 5, demo
  --bonus   15000 (default), 10000, 20000, none
  --difficulty  medium-hard (default), easy, medium, hard
The other games get MAME's default game switches.
"""
import argparse
import os
import struct
import sys
import tempfile
import xml.etree.ElementTree as ET
import zipfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import mra2rom  # noqa: E402

STREAM_LEN = 0x224200
FLASH_BASE = 0x100000
FLASH_END  = 0x800000          # 8 MB flash on the Tang Nano 20K
GAMES = [                      # menu order = game id order
    ("paperboy", "Paperboy"),
    ("720",      "720 Degrees"),
    ("ssprint",  "Super Sprint"),
    ("csprint",  "Championship Sprint"),
    ("apb",      "APB"),
]
# MAME's default game switches (the same encoding as the core's dip_game). 720's differ from
# the MiSTer OSD's first entries, which ask for 2 credits a game.
FACTORY_GAME_DIP = {1: 0x55}
COINS = {"1c1c": 0b00, "2c1c": 0b01, "3c1c": 0b10, "4c1c": 0b11}
LIVES = {"4": 0, "demo": 1, "3": 2, "5": 3}
BONUS = {"15000": 0, "none": 1, "10000": 2, "20000": 3}
DIFF = {"medium-hard": 0, "easy": 1, "medium": 2, "hard": 3}


def dip_bytes(args, gid):
    if args.coins == "free":
        coin = 0b111 << 5                       # sw1-3 Bonus Adder on on on = free play
    else:
        coin = COINS[args.coins]                # sw7-8 coins per credit
    if gid == 0:
        game = (LIVES[args.lives] << 4) | (BONUS[args.bonus] << 2) | DIFF[args.difficulty]
    else:
        game = FACTORY_GAME_DIP.get(gid, 0)
    return coin, game


def descriptor(mra):
    root = ET.parse(mra).getroot()
    rom = next(r for r in root.findall("rom") if r.get("index") == "1")
    return bytes(int(t, 16) for t in rom.findtext("part").split())


def encode(data, minrun=16):
    out = bytearray()
    i, n, lit = 0, len(data), 0

    def flush(end):
        nonlocal lit
        s = lit
        while s < end:
            k = min(end - s, 0x7fffff)
            out.extend(struct.pack(">I", k)[1:])
            out.extend(data[s:s + k])
            s += k

    while i < n:
        j = i
        while j < n and data[j] == data[i]:
            j += 1
        if j - i >= minrun:
            flush(i)
            s = i
            while s < j:
                k = min(j - s, 0x7fffff)
                out.extend(struct.pack(">I", 0x800000 | k)[1:])
                out.append(data[i])
                s += k
            lit = j
        i = j
    flush(n)
    out.extend(b"\0\0\0")
    return bytes(out)


def decode(body):
    out = bytearray()
    i = 0
    while True:
        w = int.from_bytes(body[i:i + 3], "big")
        i += 3
        n = w & 0x7fffff
        if n == 0:
            return bytes(out)
        if w & 0x800000:
            out += bytes([body[i]]) * n
            i += 1
        else:
            out += body[i:i + n]
            i += n


def mra_without_missing_eeprom(mra, romdir):
    """Sprint zips from older MAME sets lack the <set>-eeprom.bin file the MRA asks for.
    Swap it for a blank (0xff) EEPROM: the game then writes its factory settings itself."""
    tree = ET.parse(mra)
    rom = next(r for r in tree.getroot().findall("rom") if r.get("index") == "0")
    zips = rom.get("zip", "").split("|")
    names = set()
    for z in zips:
        p = os.path.join(romdir, z)
        if os.path.exists(p):
            names |= {os.path.basename(x) for x in zipfile.ZipFile(p).namelist()}
    changed = []
    for part in list(rom):
        nm = part.get("name") if part.tag == "part" else None
        if nm and nm.endswith("-eeprom.bin") and nm not in names:
            part.attrib.clear()
            part.set("repeat", "512")
            part.text = "FF"
            changed.append(nm)
    if not changed:
        return mra, []
    rom.attrib.pop("asm_md5", None)
    tmp = tempfile.NamedTemporaryFile("wb", suffix=".mra", delete=False)
    tree.write(tmp)
    tmp.close()
    return tmp.name, changed


def main():
    here = os.path.dirname(os.path.abspath(__file__))
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--romdir", required=True, help="folder with the MAME zips")
    ap.add_argument("--games", default=",".join(g for g, _ in GAMES),
                    help="comma-separated list (default: every game whose zip is found)")
    ap.add_argument("-o", "--out", default="nanosys2_roms.bin")
    ap.add_argument("--coins", default="1c1c", choices=list(COINS) + ["free"])
    ap.add_argument("--lives", default="4", choices=list(LIVES))
    ap.add_argument("--bonus", default="15000", choices=list(BONUS))
    ap.add_argument("--difficulty", default="medium-hard", choices=list(DIFF))
    ap.add_argument("--force", action="store_true", help="write the image even if ROM CRCs differ")
    ap.add_argument("--streams", help="also write each decoded stream to this folder (for the simulation)")
    args = ap.parse_args()

    want = [g.strip() for g in args.games.split(",") if g.strip()]
    image = bytearray()
    for gid, (setname, title) in enumerate(GAMES):
        if setname not in want:
            continue
        if not os.path.exists(os.path.join(args.romdir, setname + ".zip")):
            print(f"{title}: {setname}.zip not found, skipped")
            continue
        mra = os.path.join(here, "mra", setname + ".mra")
        mra_use, blanked = mra_without_missing_eeprom(mra, args.romdir)
        try:
            data, bad_crc, info = mra2rom.build(mra_use, args.romdir)
        except mra2rom.MraError as e:
            sys.exit(f"{title}: error: {e}")
        if blanked:
            print(f"{title}: {', '.join(blanked)} not in the zip, using a blank EEPROM")
        if len(data) != STREAM_LEN:
            sys.exit(f"{title}: error: the stream is {len(data):#x} bytes, expected {STREAM_LEN:#x}")
        if bad_crc:
            print(f"{title}: warning: CRC mismatch in: " + ", ".join(bad_crc))
            if not args.force:
                sys.exit("not writing the image; use --force to write it anyway")
        desc = descriptor(mra)
        if desc[1] != gid:
            sys.exit(f"{title}: descriptor game id {desc[1]} != {gid}")
        body = encode(data)
        assert decode(body) == data
        coin, game = dip_bytes(args, gid)
        hdr = b"SYS2" + struct.pack(">I", len(body)) + bytes([coin, game, 0x80, gid, desc[2], desc[0], 0, 0])
        if len(image) % 0x1000:
            image += b"\xff" * (0x1000 - len(image) % 0x1000)
        print(f"{title}: at flash {FLASH_BASE + len(image):#08x}, {len(body) + 16:#x} bytes")
        image += hdr + body
        if args.streams:
            os.makedirs(args.streams, exist_ok=True)
            with open(os.path.join(args.streams, setname + ".bin"), "wb") as f:
                f.write(data)
    if not image:
        sys.exit("no games found")
    if FLASH_BASE + len(image) > FLASH_END:
        sys.exit(f"the image is {len(image):#x} bytes and does not fit in the flash "
                 f"({FLASH_END - FLASH_BASE:#x} bytes free after the bitstream); use --games")
    if len(image) % 0x1000:
        image += b"\xff" * (0x1000 - len(image) % 0x1000)
    image += b"\xff" * 16          # the chain ends at the next header, which must not say SYS2
    with open(args.out, "wb") as f:
        f.write(image)
    print(f"{args.out}: {len(image):#x} bytes")
    print(f"write it with:  openFPGALoader -b tangnano20k --external-flash -o {FLASH_BASE:#x} {args.out}")


if __name__ == "__main__":
    main()
