# BX3D for the Atari ST / STE

Pre-rendered 3D shown as shared 8 × 8 tiles on an Atari ST, after **BX3D**, the "3D scene
codec" Benj Edwards wrote for the NES (<https://www.bxfoundry.com/bx3d/>). The Atari computes
no 3D picture: a computer renders the views ahead of time, the pictures are cut into tiles,
similar tiles are stored once, and the machine copies tiles.

Credit Benj Edwards for the idea. Nothing from his site is used here (no picture, no data, no
code); the scenes are rendered by the tools of this repository.

| Program | What it shows | Machine |
|---|---|---|
| `examples/bx3d` (BX3D-ST) | a lit 3D object turning at 50 pictures per second, then the light turning around it | any ST / STE / Mega STE / TT / Falcon, 512 KB, colour |
| `examples/bx3d-world` (BXWORLD) | an island seen from 32 camera angles, a 320 × 200 window that scrolls over it, a hero who walks, jumps and goes behind the scenery, 8 coins to find, a demo that plays alone | STE or Mega STE, 2 MB, colour |

**Status.** The measurements in `docs/bx3d-tile-codec.md` come from the Hatari 2.4.1 emulator
with real TOS ROMs. On real hardware, BXWORLD 0.0.2 was reported working on a Mega STE; nothing
else has been checked on a real machine.

## Build

Needs: `make`, a C compiler with OpenMP, Python 3 with numpy and Pillow, and the
[vasm](http://sun.hasenbraten.de/vasm/) assembler built as `vasmm68k_mot` (Motorola syntax,
m68k). `upx` for the floppy image.

```sh
make                       # build/bx3d/BX3D.PRG and build/bx3d-world/BXWORLD.PRG (about 3 minutes)
make VASM=/path/to/vasmm68k_mot
make floppy                # build/bx3d-world/BXWORLD.ST, the program packed by UPX
make -C examples/bx3d-world TILES=16384   # larger tile library: a little sharper, 262 KB more RAM
```

## Test in Hatari

`make test` assembles a test build of the world that plays the recorded demo by itself, runs it
in Hatari without a screen (Xvfb, xdotool) in fast forward, reads back the counters and the
bitmaps the program dumps, and checks that the hero ends where `route.py` planned with the 8
coins. It needs a TOS 1.62 ROM, which is **not** in this repository and must never be added to
it:

```sh
mkdir tos && cp /your/TOS162.IMG tos/      # tos/ is in .gitignore
make test
python3 examples/bx3d-world/test_world.py build/bx3d-world --machine megaste --tos /your/TOS206.IMG
```

## Layout

| Path | Content |
|---|---|
| `docs/bx3d-tile-codec.md` | what BX3D does, the ST codec, the STE world: design, file formats, measurements, lessons. Its references to `docs/NN` point to the *atari-st-claude-playbook* repository this work started in |
| `tools/bx3d_render.py` | renders a mesh (built-in shapes or OBJ) with lighting and shadows to PNG frames |
| `tools/bx3d_pack.py` | PNG frames → `.bx3`: 16 colours, shared tile library, one map per frame |
| `examples/bx3d/` | the `movep.l` tile player and its Makefile |
| `examples/bx3d-world/` | `render.c` (ray tracer of the island, hero and coins), `pack_world.py`, `route.py` (the demo), `world.s` (the engine), `test_world.py` |
| `tools/hatari_run.py`, `tools/hatari-joysticks.cfg` | Hatari without a screen: screenshots, keys, files written by the program |
| `tools/mkst.py`, `tools/txt2st.py`, `tools/prg_info.py` | floppy image, texts for the Atari, PRG header |

## Rules kept in this work

- No claim without a run that backs it; what is seen in the emulator only is said so.
- Nothing copyrighted in the repository: no TOS ROM, no game, no excerpt of one.
- Delivered executables are numbered and show their number on screen.

MIT licence (see `LICENSE`).
