**Discord:** https://discord.gg/5xEezr7ku | **Destek / Support:** [Ko-fi](https://ko-fi.com/volkytolky) · [Buy Me a Coffee](https://buymeacoffee.com/volkybaba) · [Patreon](https://patreon.com/volkytolky) · [YouTube](https://youtube.com/@Volkybaba)

## Notes

Thanks to [elyosh](https://github.com/elyosh) for OpenTIE, the open-source
reimplementation of Star Wars: TIE Fighter that this port is built on, and
for the aeron framework it uses.

This port runs the 1995 Collector's CD-ROM or the 1998 Windows edition of
TIE Fighter, natively on aarch64 (SDL2-backend GLES shim, no Vulkan). Game data is NOT included —
you must provide your own legally owned copy (see the install instructions
in port.json). All 105 missions are playable: the original battles B1–B7,
Defender of the Empire (B8–B10), Enemies of the Empire (B11–B13), the
historical missions, and training.

Features added for handheld play:
- Brightness slider (Video settings, 50–300%) that brightens every scene
- Fn (guide) button takes screenshots (frontscreen / moviescreen /
  flightscreen BMPs in conf/TotallyOpen/OpenTIE/)
- Abort Mission from the in-flight settings menu (Game page, top)
- Start pauses, Select opens the settings menu

## Controls

| Button | Action |
|--|--|
| Left / Right analog | Mouse cursor |
| A | Left click / fire |
| B | Right click |
| X | Space |
| Y | Enter |
| Start | Enter / pause |
| Select | Escape / settings menu |
| L1 / R1 | Q / E |
| L2 / R2 | Tab / Backspace |
| L3 / R3 | Enter / Escape |
| D-Pad | Arrow keys |
| Fn (guide) | Screenshot |

## Compile

git clone https://github.com/elyosh/OpenTIE.git
cd OpenTIE
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DTIE_VERSION=0.50 -DTIE_BUILD_TOOLS=OFF
cmake --build build --target OpenTIE -j2
