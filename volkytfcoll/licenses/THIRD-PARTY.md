Third-party components bundled with this port
================================================

- OpenTIE (reimplementation of Star Wars: TIE Fighter) — GPLv3
  See OpenTIE-LICENSE. Source: https://github.com/elyosh/OpenTIE
  Volkyport fork (shim branch — this port's source): https://github.com/Volkybaba/OpenTIE/tree/shim
- aeron (rendering/input framework used by OpenTIE) — GPLv3
  See aeron-LICENSE. Source: https://github.com/elyosh/aeron
  Volkyport fork (opentie-shim branch — this port's aeron): https://github.com/Volkybaba/Aeron/tree/opentie-shim
- imuse (MIDI music engine used by the OpenTIE shim build) — GPLv3
  Upstream: https://github.com/elyosh/imuse
  Volkyport fork (shim branch — used by volkytfcoll only): https://github.com/Volkybaba/imuse/tree/shim
- SDL3 (libSDL3.so.0) — zlib license
  https://github.com/libsdl-org/SDL
- FFmpeg libraries (libavcodec, libavformat, libavutil, libswresample) — LGPL 2.1+
  https://ffmpeg.org
- zstd (libzstd.so.1) — BSD license
  https://github.com/facebook/zstd
- gptokeyb (gamepad-to-keyboard mapper, provided by PortMaster) — GPLv3
  https://github.com/PortsMaster/gptokeyb

No Star Wars / TIE Fighter game data is included in this port. The user
must provide their own legally owned TIE Fighter game data (1995
Collector's CD-ROM or 1998 Windows edition) in volkytfcoll/gamedata.
