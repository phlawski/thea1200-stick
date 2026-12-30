---
title: Home
layout: home
nav_order: 1
---

# TheA1200 stick

Notes, configurations and helper scripts for a USB stick for the TheA1200
(Retro Games Ltd, Amiberry-based, firmware 1.0.5): a clean Workbench 3.2.3
system disk built from your own AmigaOS 3.2 CD, with RTG, a collection of
WHDLoad games and demos, and switchable emulator profiles.

**Work in progress.** This is a hobby project and it changes often. Much of it
is experiments, and expect rough edges.

## Where to start

The guide uses the scripts, templates and profiles in the repository, so first
clone it (`git clone https://github.com/phlawski/thea1200-stick.git`) or
download it as a ZIP from the repository page.

- [Build the stick]({{ site.baseurl }}{% link TUTORIAL.md %}): the step-by-step guide, from an
  empty USB stick, an AmigaOS 3.2 CD and a games collection (CaffeineOS or
  your own) to the first boot.
- [Profiles]({{ site.baseurl }}{% link profiles.md %}): the emulator profiles and how to switch
  between them.
- [Demos to watch]({{ site.baseurl }}{% link demos.md %}): how well each demo runs on the box.
- [Changelog]({{ site.baseurl }}{% link changelog.md %}): what is new.

Nothing here is Amiga software. No ROMs, disk images, games or demos are
included. The scripts, profiles and documents are under the MIT licence; see
the [repository](https://github.com/phlawski/thea1200-stick).

## What is next

The demo ratings stay as they are for now. Plans, with no dates:

- Games: try the games from the collection and the RTG games, such as Duke
  Nukem 3D, on the 68040 profiles, and write down what works.
- A 68060 profile, with and without the JIT, mainly for games.
- Fix the plain (non-WHDLoad) CaffeineOS game folders that do not start
  because of missing libraries.
- Find out whether the box's trimming of the system disk can be stopped (see
  "Open problems" in the tutorial).
- Look at the newer CaffeineOS image, to see whether it changes the tutorial
  and whether it fixes the game folders above.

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

The guide uses the games and demos from [CaffeineOS](https://4everamiga.net/index.html).
You can bring your own WHDLoad collection instead.
