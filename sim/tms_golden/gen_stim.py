#!/usr/bin/env python3
"""Stimulus for the TMS5220 equivalence test: 'cycle wsn rsn dbus' lines, applied on the falling
clock edge of that cycle. Episodes of Speak External + LPC bytes at a 6502-like pump rate, with
occasional hardware resets, Reset/Read Byte commands and status reads."""
import random, sys
random.seed(int(sys.argv[2]) if len(sys.argv) > 2 else 1)
N = int(sys.argv[1]) if len(sys.argv) > 1 else 40
c = 2000; ev = []
st = {"w": 1, "r": 1, "d": 0}
def put(**k):
    st.update(k); ev.append((c, st["w"], st["r"], st["d"]))
def wr(v):
    global c
    put(d=v); c += 1; put(w=0); c += 60 + random.randrange(400); put(w=1)
for e in range(N):
    nb = 20 + random.randrange(300)
    if random.randrange(20) == 0:
        put(r=0, w=0); c += 200; put(r=1, w=1)
    if random.randrange(10) == 0: wr(0x70)
    if random.randrange(10) == 0: wr(0x10)
    wr(0x60)
    for i in range(nb):
        wr(0 if random.randrange(7) == 0 else random.randrange(256))
        if random.randrange(8) == 0:
            c += 1; put(r=0); c += 60 + random.randrange(200); put(r=1)
        c += 500 + random.randrange(40000)
    c += random.randrange(400000)
with open("stim.txt", "w") as f:
    for (cy, w, r, d) in ev: f.write(f"{cy} {w} {r} {d:02x}\n")
    f.write(f"{c + 1000} 1 1 00\n")
print(len(ev), "events,", c, "cycles")
