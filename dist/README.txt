BX3D for the Atari ST / STE - binaries
======================================

Pre-rendered 3D shown as shared 8x8 tiles, after BX3D, the "3D scene
codec" Benj Edwards wrote for the NES. Sources and documentation:
https://github.com/stephane-perez/atari-st-bx3d

OBJECT\BX3D.PRG
  A lit 3D object turning at 50 pictures per second.
  Any ST, STE, Mega STE, TT or Falcon, 512 KB, colour monitor.

WORLDSTE\BXWORLD.PRG   (and BXWORLD.ST, a 720 KB floppy image)
  An island seen from 32 camera angles, with hardware scrolling.
  STE or Mega STE, 2 MB or more, colour monitor.

WORLD1MB\BXWORLD.PRG   (and BXWORLD.ST, a 720 KB floppy image)
  The same island without hardware scrolling.
  ST, STE or Mega STE, 1 MB or more, colour monitor. It needs about
  821 KB of free memory: few AUTO programs and accessories.

The BX3D folder can be copied as it is to an Atari disk: every name
keeps to the 8+3 characters of TOS.

On the floppy images the program is packed by UPX and unpacks itself
at start (a few seconds).

Keys of the worlds
  D at the title     the demo (plays alone)
  arrows / joystick  walk          Space / fire   jump
  F1 F2              turn the camera              Esc   quit

These files were built automatically and were not run. The same
sources were tested in the Hatari emulator; on real hardware only the
STE world 0.0.2 was reported working, on a Mega STE. See the
documentation for what was measured.
