# BX3D for the Atari ST / STE. See README.md.
#   make            both programs in build/
#   make test       plays the demo of the world in Hatari (needs a TOS 1.62 ROM, see README.md)
#   make floppy     build/bx3d-world/BXWORLD.ST (needs upx)
all: object world
object:
	$(MAKE) -C examples/bx3d
world:
	$(MAKE) -C examples/bx3d-world
test:
	$(MAKE) -C examples/bx3d-world test
floppy:
	$(MAKE) -C examples/bx3d-world floppy
clean:
	rm -rf build
.PHONY: all object world test floppy clean
