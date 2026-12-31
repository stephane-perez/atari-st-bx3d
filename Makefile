# BX3D for the Atari ST / STE. See README.md.
#   make            the three programs in build/
#   make test       plays the demo of both worlds in Hatari (needs TOS ROMs, see README.md)
#   make floppy     a floppy image of each world (needs upx)
#   make dist       build/dist/BX3D/: what the continuous integration publishes
VASM ?= vasmm68k_mot
W = $(MAKE) -C examples/bx3d-world VASM=$(VASM)
all: object world
object:
	$(MAKE) -C examples/bx3d VASM=$(VASM)
world:
	$(W)
ste 1mb test test-ste test-1mb floppy:
	$(W) $@
# Folder and file names keep to the 8+3 upper-case names of TOS: the folder is copied as it is
dist: all floppy
	rm -rf build/dist
	mkdir -p build/dist/BX3D/OBJECT build/dist/BX3D/WORLDSTE build/dist/BX3D/WORLD1MB
	cp build/bx3d/BX3D.PRG build/dist/BX3D/OBJECT/
	cp build/bx3d-world-ste/BXWORLD.PRG build/bx3d-world-ste/BXWORLD.ST build/dist/BX3D/WORLDSTE/
	cp build/bx3d-world-1mb/BXWORLD.PRG build/bx3d-world-1mb/BXWORLD.ST build/dist/BX3D/WORLD1MB/
	python3 tools/txt2st.py dist/README.txt build/dist/BX3D/README.TXT
clean:
	rm -rf build
.PHONY: all object world ste 1mb test test-ste test-1mb floppy dist clean
