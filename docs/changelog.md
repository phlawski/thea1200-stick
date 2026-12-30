---
title: Changelog
nav_order: 5
---

# Changelog

What changed, newest first. Dates are in the form year-month-day.

## 2026-12-30: own games instead of CaffeineOS

- Changed: the tutorial now treats the CaffeineOS image as optional. Section 2
  describes the `Stuff/` folder layout, so you can fill it with your own
  WHDLoad games and demos instead, and says where iGame and its libraries come
  from in that case (GitHub release and Aminet).
- Changed: `Setup-System` no longer stops when the optional iGame libraries
  are not in `Share:igame`.
- Added: a warning that Scan Repositories over an existing iGame list adds
  every game a second time, and how to rebuild the list.
- Added: a note that iGame's Right Amiga menu shortcuts only work while the
  pointer is outside the game list.

## 2026-12-30: 68020 JIT profile and clearer profile descriptions

- Added: profile 5, `UseCleanAGARTGJIT` (`clean_agartgjit.cfg`): the first
  profile with the JIT and the FPU JIT switched on, a 68020 with AGA and RTG.
  It is experimental and was added to compare the JIT on the 68020 with the
  68040 profiles. It has its own menu entry in `Profile`, and the menu
  screenshot now shows five entries.
- Changed: every profile is now described in the same way, as CPU, JIT,
  chipset and RTG, in the `Profile` menu, the `Use...` scripts, the profiles
  README and the profiles page.
- Changed: the profiles no longer set `amiberry.open_gui=F10`. They keep
  `amiberry.ignore_gui=no`, so the Amiberry menu can be opened, but assign no
  key, because F10 is the usual WHDLoad quit key and the keyboard has no F11
  or F12. The profiles page explains how to add a key.
- Added: a known problem in the tutorial. The box runs Amiberry-Lite 5.8.10,
  whose configuration screen has no 68060 option, so a configuration with
  `cpu_model=68060` cannot start (black screen).

## 2026-12-29: recommended 68040 profile and tutorial fixes

- Changed: the 68040 without the JIT is now the recommended profile. Installing
  the CPU libraries is no longer optional in the tutorial, and Section 7 tells
  you to start with `clean_aga040nojit.cfg`. The profiles page and the
  profiles README mark `UseCleanAGA040NoJIT` as recommended.
- Changed: the profiles page now follows the `Profile` menu, with the menu
  number, script and configuration file of each profile, and a short answer
  on which one to use. It also fixes a wrong statement that every profile runs
  without the JIT (profile 3 uses it), and adds a note that every profile uses
  an 8 MB RTG card, because other users report crashes with larger sizes.
- Fixed: Section 4.4 now says that the `Build-Update` configuration is ready to
  use, with the ROM and the four update disks already set, and it lists the
  `updates/ADFs` and `updates/ROMs` folders. The DiskDoctor screenshot now sits
  where the prompt is described, and the DiskDoctor file is named.
- Added: a rating for "When We Ride On Our Enemies" (9.5/10 on the 68040 JIT
  profile).
- Added: `scripts/serve-docs.sh` and a Gemfile, to preview the documentation
  site locally before committing (`scripts/serve-docs.sh`, or `build` for a
  one-off check).

## 2026-12-28: profile menu and 68040 profile

- Changed: the helper scripts that sat in the top folder now live in
  `scripts/`, with the sample unit lists in `scripts/examples/`. The tuning
  configurations moved to `profiles/Old/variants/`.
- Changed: `scripts/write-image.sh` takes the image and the disk as
  arguments instead of a fixed image path.
- Added: a `Profile` script that lists the profiles of the clean disk in a
  requester, marks the active one and switches with one click. A new page,
  "Fine-tuning Workbench", describes it and how to put it on the desktop.
- Added: an icon for the `Profile` menu, a small mixer panel, which is part of
  the repository.
- Changed: the README is shorter and points to the documentation site. The
  Origin rating is now 6/10, and The Engine has a note that it runs a lot
  better on the experimental 68040 JIT profile.
- Known issue: the box can trim the system disk (`thea1200_clean.vhd`) after a
  session and leave the stick's exFAT cluster chain too long, so macOS says
  the stick was not ejected properly. `diskutil repairVolume` fixes it without
  changing any file. The tutorial now says how to check the stick, and a
  workaround is being tested.
- Added: a short question and answer on why no ready-made image is offered.
- Added: more AGA demo ratings (including a new subsection for demos that run
  without WHDLoad), and the firmware and Amiberry versions at the top of the
  demo list.
- Added: experimental 68040 profiles for the clean disk, with and without the
  JIT. The CPU libraries are installed with the 3.2 installer's "Install CPU
  Support Libraries" option, which works. Early results: without the JIT the
  heavy AGA demos run better, with the JIT one demo crashed. More tests are
  planned, including frame skipping and blitter settings for the no-JIT one.
- Changed: the 68040 no-JIT profile uses lighter frame skipping (3 instead of
  4). The demos look a little smoother and the remaining slowdowns stay the
  same. Two other tests did not help: a faster blitter produced glitches and a
  missing picture in demos, and the original CPU speed (`cpu_speed=real`) was
  far too slow (793 Dhrystones).

## 2026-12-27: first public version

### Added

- The step-by-step tutorial, with screenshots and a photograph of the finished
  result on the box. The whole guide was followed from a blank disk and the
  disk was tested on a real TheA1200: an AGA demo (Cuzco) and an ECS demo
  (9 Fingers) both run.
- Amiga scripts for the post-install setup (`Setup-System`, `Setup-Extras`).
- Amiberry configuration templates (`Build-Install`, `Build-Update`,
  `Build-Daily`) and a script that fills in your own folders. It never
  overwrites an existing configuration.
- A table of download links for the post-install software.
- Credits for the configurator author and for CaffeineOS.
- The website, built with Just the Docs, and the MIT licence.

### Changed

- The clean Workbench 3.2.3 disk is now the stick's default. The older
  PiStorm-derived disk stays as an optional extra.
- The update step uses the 3.2.3 Kickstart (47.115). With the older ROM the
  installer asks for a Modules disk and a machine model, and a wrong answer
  leaves the disk unbootable.

### Fixed

- Large "hammer" folder icons in the games tree are replaced with the Glow
  drawer icon, and the iGame tool icons no longer ask for a file to execute.

## 2026-12-26: profiles and scripts

- Added profiles for the clean disk (AGA with RTG, and the demos RTG profile)
  and moved the older profiles into `Old`.
- Added the scripts for preparing the games tree and the first version of the
  tutorial.

## 2026-12-24: first notes

- Added the README, the emulator profiles with their switch scripts, the list
  of demos to watch with how well each runs, and the scripts and lists used
  to prepare the stick.
