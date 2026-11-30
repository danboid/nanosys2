#!/usr/bin/env python3
"""Write src/menu_text.hex: the NanoSys2 menu screen, 64 x 32 characters (40 x 30 shown).
Row 0 must stay blank (the loading rows read it when nothing is loading)."""
import os
W, H = 64, 32
rows = {
    4:  "ATARI SYSTEM 2",
    6:  "FOR THE TANG NANO 20K",
    8:  "TANG NANO PORT: DAN MACDONALD",
    11: "PAPERBOY",
    12: "720 DEGREES",
    13: "SUPER SPRINT",
    14: "CHAMPIONSHIP SPRINT",
    15: "APB (TURN THE SCREEN LEFT)",
    19: "NO GAME FOUND IN FLASH",
    20: "LOADING...",
    25: "UP/DOWN: CHOOSE   A OR START: PLAY",
    27: "SELECT+START FOR 2 S: MENU",
}
cols = {r: 11 for r in range(11, 16)}
buf = [[0x20] * W for _ in range(H)]
for r, t in rows.items():
    c = cols.get(r, (40 - len(t)) // 2)
    for i, ch in enumerate(t):
        buf[r][c + i] = ord(ch)
out = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "src", "menu_text.hex")
with open(out, "w") as f:
    for r in buf:
        for ch in r:
            f.write(f"{ch:02x}\n")
print("wrote", os.path.normpath(out))
