# TheA1200 stick

Notes, configurations and helper scripts for a USB stick for the TheA1200
(Retro Games Ltd, Amiberry-based, firmware 1.0.5): a clean Workbench 3.2.3
system disk built from your own AmigaOS 3.2 CD, with RTG, a collection of
WHDLoad games and demos, and switchable emulator profiles.

**Read the documentation at <https://phlawski.github.io/thea1200-stick/>.** It
holds the step-by-step tutorial, the profiles, the list of demos and how well
each runs, and the changelog. The same pages are in `docs/` here.

**Work in progress.** This is a hobby project and it changes often. Expect
rough edges. Reports and fixes are welcome.

Nothing here is the Amiga software itself. No ROMs, disk images, games or
demos are included, and `.gitignore` keeps them out.

## Layout

- `docs/` the documentation (GitHub Pages), including `docs/TUTORIAL.md`.
- `profiles/` the emulator profiles, the `Profile` menu and the `Use...`
  switch scripts, and a README that is also copied to the stick.
- `amiberry/` Amiberry configuration templates for building the system disk.
- `scripts/` helper scripts: `amiga/` runs inside the emulated Amiga, the
  others prepare the games tree, write the Amiberry configurations and write
  an image to the stick. Read `scripts/write-image.sh` before running it: it
  uses `sudo` and writes to a raw disk.

## Licence

The scripts, profiles and documents in this repository are released under the
MIT licence (see `LICENSE`). That covers only the files here: AmigaOS, the
Kickstart ROMs, WHDLoad, CaffeineOS and every game and demo belong to their
owners.
