# BX3D for the Atari ST / STE. See README.md.
#   make            the three programs in build/
#   make test       plays the demo of both worlds in Hatari (needs TOS ROMs, see README.md)
#   make floppy     a floppy image of each world (needs upx)
#   make dist       build/dist/: what the continuous integration publishes
VASM ?= vasmm68k_mot
W = $(MAKE) -C examples/bx3d-world VASM=$(VASM)
all: object world
object:
	$(MAKE) -C examples/bx3d VASM=$(VASM)
world:
	$(W)
ste 1mb test test-ste test-1mb floppy:
	$(W) $@
dist: all floppy
	rm -rf build/dist
	mkdir -p build/dist/bx3d-object build/dist/bx3d-world-ste build/dist/bx3d-world-1mb
	cp build/bx3d/BX3D.PRG build/dist/bx3d-object/
	cp build/bx3d-world-ste/BXWORLD.PRG build/bx3d-world-ste/BXWORLD.ST build/dist/bx3d-world-ste/
	cp build/bx3d-world-1mb/BXWORLD.PRG build/bx3d-world-1mb/BXWORLD.ST build/dist/bx3d-world-1mb/
	python3 tools/txt2st.py dist/README.txt build/dist/README.TXT
clean:
	rm -rf build
.PHONY: all object world ste 1mb test test-ste test-1mb floppy dist clean
