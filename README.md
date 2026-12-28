# TheA1200 stick

Notes, configs and helper scripts for a USB stick for the TheA1200 (Retro
Games Ltd, Amiberry-based, firmware 1.0.5): a clean Workbench 3.2.3 system
disk built from your own AmigaOS 3.2 CD, with RTG, a collection of WHDLoad
games and demos, music, and switchable emulator profiles.

Start with [docs/TUTORIAL.md](docs/TUTORIAL.md): it builds the whole stick
from an empty USB stick, an AmigaOS 3.2 CD and a CaffeineOS image. The games
and demos are extracted with
[amiga-pfs3-extract](https://github.com/phlawski/amiga-pfs3-extract).

**Work in progress.** This is a hobby project and it changes often. Much of
it is experiments: profiles are tried, kept or thrown away, scripts are
rewritten, and some steps in the tutorial have been done by hand but not yet
run end to end. Expect rough edges, and check the commit history for what has
changed. Reports and fixes are welcome.

Nothing here is the Amiga software itself. No ROMs, disk images, games or
demos are included, and `.gitignore` keeps them out.

## Layout

- `docs/TUTORIAL.md` the step-by-step build guide.
- `scripts/amiga/` the `Setup-System` and `Setup-Extras` scripts run inside
  the emulated Amiga, and `scripts/prepare-stuff.sh` for the games tree.
- `amiberry/` Amiberry configuration templates for building the system disk,
  and `scripts/make-amiberry-configs.sh` to write them with your own paths.
- `profiles/` the emulator profiles, the `Use...` switch scripts and a
  README that is also copied to the stick. `profiles/Old/` holds earlier
  experiments, including the configurations tried while tuning performance
  (`profiles/Old/variants/`).
- `docs/Demos-to-watch.txt` a list of demos with how well each runs.
- `scripts/find-unfriendly-units.py`, `scripts/make-missing-icons.py`,
  `scripts/pack-units.sh` and `scripts/apply-glow-drawers.py` prepare the game
  collection for an exFAT stick (illegal names, missing icons, GlowIcons
  drawer icons). `scripts/examples/` holds sample output of the first one.
- `scripts/write-image.sh` writes a prepared exFAT disk image to the stick
  with `dd`. Read it before running it: it uses `sudo` and writes to a raw
  disk.

## How profiles work

The stick holds a system disk, for example `thea1200_clean.vhd`. The machine
reads the configuration file `thea1200_clean.cfg` next to it when the disk starts from
the Carousel. Each `Use...` script copies one profile over that file. The
change applies the next time the disk is started from the Carousel; a soft
reset is not enough.

## Findings

- The JIT caused crackling music. A 68040 without JIT plays modules cleanly.
- Old demos run best with relaxed blitter settings and frame skipping.
  Frame skipping, not the RTG card, was the main cost on the RTG demo profile.
- The firmware's Amiberry is older than current releases. A few demos crash
  at the end; newer Amiberry builds are expected to behave better.
- The stick uses exFAT with 16 KB clusters. macOS adds hidden `._*` files
  when copying; delete them before ejecting.

## Changelog

What is new is listed in the [changelog](docs/changelog.md).

## Licence

The scripts, profiles and documents in this repository are released under the
MIT licence (see `LICENSE`). That covers only the files here: AmigaOS, the
Kickstart ROMs, WHDLoad, CaffeineOS and every game and demo belong to their
owners.

## Questions

**Can I get a ready-made image?** No. It would contain AmigaOS, the Kickstart
ROM, WHDLoad and the games, which belong to their owners and cannot be sold or
passed on. The tutorial and the scripts are here so that you can build the
stick from your own copies. It takes a few hours, and most of that is waiting
for downloads: start the CaffeineOS download first.

## Credits

This project was inspired by the TheA1200 configurator by Wolfgang Kierdorf
([YouTube channel "RETRO is the new black"](https://www.youtube.com/@RetroWK)): the
[configurator repository](https://github.com/RetroIsTheNewBlack/thea1200) and
the [write-up on Amigatronics](https://en.amigatronics.com/2026/12/22/thea1200-configurator/).
It showed how the box reads its configuration from the stick and how to set up
RTG, and the Amiberry GUI hotkey line in the profiles comes from it. Many
thanks for the work and for sharing it.

The games and demos come from [CaffeineOS](https://4everamiga.net/index.html).
