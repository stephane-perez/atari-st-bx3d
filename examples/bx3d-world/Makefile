# BXWORLD (docs/bx3d-tile-codec.md): a BX3D-style world, in two versions built from the
# same rendered island:
#   ste   world.s     STE / Mega STE, 2 MB or more: hardware scrolling, 8192 tiles
#   1mb   world1mb.s  ST / STE / Mega STE, 1 MB: no hardware scrolling, 4096 tiles
#
#   make -C examples/bx3d-world            both programs
#   make -C examples/bx3d-world ste        build/bx3d-world-ste/BXWORLD.PRG (about 1.2 MB)
#   make -C examples/bx3d-world 1mb        build/bx3d-world-1mb/BXWORLD.PRG (about 720 KB)
#   make -C examples/bx3d-world test       plays both demos in Hatari (needs tos/TOS162.IMG
#                                          and tos/TOS104.IMG); test-ste, test-1mb for one
#   make -C examples/bx3d-world floppy     a 720 KB floppy image of each, packed by UPX
# Needs a C compiler with OpenMP, Python 3 with numpy, Pillow and lz4, vasm.
ROOT   ?= ../..
VASM   ?= vasmm68k_mot
RENDER ?= $(ROOT)/build/bx3d-world-render
STE    ?= $(ROOT)/build/bx3d-world-ste
LITE   ?= $(ROOT)/build/bx3d-world-1mb
# tiles in the library (32 bytes each); 16384 for the STE is a little sharper and costs 262 KB
TILES_STE ?= 8192
# 4096 is the most the 12-bit maps of the 1 MB version hold
TILES_1MB ?= 4096
CC     ?= cc
VFLAGS  = -Ftos -tos-flags=1 -no-opt -nosym -quiet

all: ste 1mb
ste: $(STE)/BXWORLD.PRG
1mb: $(LITE)/BXWORLD.PRG

$(RENDER)/render: render.c scene.h
	mkdir -p $(RENDER)
	$(CC) -O3 -ffast-math -fopenmp -Wall -o $@ render.c -lm

# 32 views (colour and depth), height map, hero and coin sprites: shared by both versions
$(RENDER)/views.rgb: $(RENDER)/render
	$(RENDER)/render $(RENDER)

$(STE)/WORLD.BIN: $(RENDER)/views.rgb pack_world.py scene.h $(ROOT)/tools/bx3d_pack.py
	mkdir -p $(STE)
	python3 pack_world.py $(RENDER) $@ --tiles $(TILES_STE) --preview $(STE)/preview.png

$(LITE)/WORLD.BIN: $(RENDER)/views.rgb pack_world.py scene.h $(ROOT)/tools/bx3d_pack.py
	mkdir -p $(LITE)
	python3 pack_world.py $(RENDER) $@ --lite --tiles $(TILES_1MB) --preview $(LITE)/preview.png

# the keys of the demo, from the height map of this very WORLD.BIN
%/demo.i: %/WORLD.BIN route.py
	python3 route.py $< -o $@

$(STE)/BXWORLD.PRG: world.s $(STE)/WORLD.BIN $(STE)/demo.i
	$(VASM) $(VFLAGS) -I$(STE) -o $@ world.s

$(LITE)/BXWORLD.PRG: world1mb.s $(LITE)/WORLD.BIN $(LITE)/demo.i
	$(VASM) $(VFLAGS) -I$(LITE) -o $@ world1mb.s

test: test-ste test-1mb
test-ste: $(STE)/WORLD.BIN $(STE)/demo.i
	VASM=$(VASM) python3 test_world.py $(STE)
test-1mb: $(LITE)/WORLD.BIN $(LITE)/demo.i
	VASM=$(VASM) python3 test_world1mb.py $(LITE)

# 720 KB floppy images with the program packed by UPX (NRV; not LZMA: minutes at 8 MHz)
floppy: $(STE)/BXWORLD.ST $(LITE)/BXWORLD.ST
%/BXWORLD.ST: %/BXWORLD.PRG
	cp $< $*/PACKED.PRG
	upx --best -q $*/PACKED.PRG
	python3 $(ROOT)/tools/mkst.py $@ BXWORLD $*/PACKED.PRG:BXWORLD.PRG

clean:
	rm -rf $(RENDER) $(STE) $(LITE)
.PHONY: all ste 1mb test test-ste test-1mb floppy clean
.SECONDARY:
