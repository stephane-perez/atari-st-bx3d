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
| `examples/bx3d-world`, `world.s` (BXWORLD 0.0.3) | an island seen from 32 camera angles, a 320 × 200 window that scrolls over it, a hero who walks, jumps and goes behind the scenery, 8 coins to find, a demo that plays alone | STE or Mega STE, 2 MB or more, colour |
| `examples/bx3d-world`, `world1mb.s` (BXWORLD 0.1.0) | the same island on a 1040 STF: no hardware scrolling, the window follows the hero by steps of 16 pixels | ST, STE or Mega STE, 1 MB, colour |

**Status.** The measurements in `docs/bx3d-tile-codec.md` come from the Hatari 2.4.1 emulator
with real TOS ROMs. On real hardware, BXWORLD 0.0.2 (the STE version) was reported working on a
Mega STE; the 1 MB version has run in Hatari only.

## Build

Needs: `make`, a C compiler with OpenMP, Python 3 with numpy, Pillow and lz4, and the
[vasm](http://sun.hasenbraten.de/vasm/) assembler built as `vasmm68k_mot` (Motorola syntax,
m68k). `upx` for the floppy image. The unmodified source archive of vasm 2.0f is in
`third_party/vasm/` (its own non-commercial licence, see the README there):

```sh
mkdir -p /tmp/vasm && tar xzf third_party/vasm/vasm.tar.gz -C /tmp/vasm --strip-components=1
make -C /tmp/vasm CPU=m68k SYNTAX=mot      # gives /tmp/vasm/vasmm68k_mot
```

```sh
make                       # the three programs (about 4 minutes)
make VASM=/path/to/vasmm68k_mot
make ste                   # build/bx3d-world-ste/BXWORLD.PRG only
make 1mb                   # build/bx3d-world-1mb/BXWORLD.PRG only
make floppy                # a 720 KB floppy image of each world, the program packed by UPX
make dist                  # build/dist/BX3D/: programs, floppy images, README.TXT (8+3 names, ready to copy to an Atari)
make -C examples/bx3d-world ste TILES_STE=16384   # larger tile library: a little sharper, 262 KB more RAM
```

Both worlds are built from the same rendered island (`build/bx3d-world-render`), the same
packer and the same demo route; only the engine and the data layout differ.

## Downloads

Every push is built by GitHub Actions (`.github/workflows/build.yml`): the run's artifact
`bx3d-atari-st` holds a zip of the binaries (a folder `BX3D` whose names all keep to the 8+3 characters of
TOS) and a zip of the sources. A tag `v*` also creates
a release with the same files. These builds are **not run**: the tests need TOS ROMs.

## Test in Hatari

`make test` assembles a test build of the world that plays the recorded demo by itself, runs it
in Hatari without a screen (Xvfb, xdotool) in fast forward, reads back the counters and the
bitmaps the program dumps, and checks that the hero ends where `route.py` planned with the 8
coins. It needs TOS ROMs (1.62 for the STE world, 1.04 for the 1 MB world), which are **not**
in this repository and must never be added to it:

```sh
mkdir tos && cp /your/TOS162.IMG /your/TOS104.IMG tos/      # tos/ is in .gitignore
make test                  # or: make test-ste, make test-1mb
python3 examples/bx3d-world/test_world.py build/bx3d-world-ste --machine megaste --tos /your/TOS206.IMG
python3 examples/bx3d-world/test_world1mb.py build/bx3d-world-1mb --machine ste --tos /your/TOS162.IMG
```

## Layout

| Path | Content |
|---|---|
| `docs/bx3d-tile-codec.md` | what BX3D does, the ST codec, the STE world, the 1 MB world (part 4): design, file formats, measurements, lessons. Its references to `docs/NN` point to the *atari-st-claude-playbook* repository this work started in |
| `tools/bx3d_render.py` | renders a mesh (built-in shapes or OBJ) with lighting and shadows to PNG frames |
| `tools/bx3d_pack.py` | PNG frames → `.bx3`: 16 colours, shared tile library, one map per frame |
| `examples/bx3d/` | the `movep.l` tile player and its Makefile |
| `examples/bx3d-world/` | `render.c` (ray tracer of the island, hero and coins), `pack_world.py`, `route.py` (the demo), `world.s` + `test_world.py` (STE engine and its test), `world1mb.s` + `test_world1mb.py` (1 MB engine and its test) |
| `dist/README.txt`, `.github/workflows/build.yml` | text shipped with the binaries; continuous integration |
| `tools/hatari_run.py`, `tools/hatari-joysticks.cfg` | Hatari without a screen: screenshots, keys, files written by the program |
| `tools/mkst.py`, `tools/txt2st.py`, `tools/prg_info.py` | floppy image, texts for the Atari, PRG header |

## Rules kept in this work

- No claim without a run that backs it; what is seen in the emulator only is said so.
- Nothing copyrighted in the repository: no TOS ROM, no game, no excerpt of one.
- Delivered executables are numbered and show their number on screen.

MIT licence (see `LICENSE`), except `third_party/vasm/` (vasm, its own licence).
