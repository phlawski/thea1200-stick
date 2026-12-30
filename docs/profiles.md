---
title: Profiles
nav_order: 3
---

# Profiles

A profile is a configuration file (`.cfg`). The box reads the file with the
same name as the system disk, next to the disk, when the disk is started from
the Carousel:

| System disk | Configuration read |
|---|---|
| `thea1200_clean.vhd` (Workbench 3.2.3) | `thea1200_clean.cfg` |
| `thea1200_wb322.vhd` (older disk, optional) | `thea1200_wb322.cfg` |

Switching profile means copying one of the files in `USB:Profiles` over that
file. The `Profile` menu and the `Use...` scripts do the copy for you.

**Short answer:** use the 68040 without the JIT (menu entry 2). It needs the CPU
libraries on the disk, which the [tutorial](TUTORIAL.html) installs. The 68020
profile is the fallback.

## How to switch profile

The quickest way for the clean disk is the `Profile` menu: double-click its
icon in `USB:Profiles`, choose a number, and carry on with step 3 below. See
[Fine-tuning Workbench](workbench-tuning.html) for the menu and for putting it
on the desktop. The `Use...` scripts do the same one profile at a time:

1. In Workbench, open `USB:Profiles` and double-click one of the `Use...`
   icons, or run it from a Shell, for example
   `Execute USB:Profiles/UseCleanAGA040NoJIT`.
2. A requester confirms which profile is now active.
3. Go back to the Carousel with the button on the box and start the disk
   again. A soft reset (Ctrl and both Amiga keys) is **not** enough: the
   configuration is only read when the disk is started from the Carousel.

## Profiles for the clean disk

The `Profile` menu lists them with the active one marked `=>`. The numbers are
the ones in the first column below.

![The Profile requester on the Workbench desktop, showing five profiles with an arrow on number 2 and buttons 1 to 5 and Cancel](images/profile-menu.png)

| Menu | Script | Configuration | Summary | Notes |
|---|---|---|---|---|
| 1 | `UseCleanAGARTG` | `clean_agartg.cfg` | 68020, no JIT, AGA, RTG | Safe fallback. Frame skipping and relaxed blitter timing; RTG kept for Workbench. |
| 2 | `UseCleanAGA040NoJIT` | `clean_aga040nojit.cfg` | 68040, no JIT, AGA, RTG | **Recommended.** As the first, with a 68040 and FPU and lighter frame skipping (3 instead of 4: a little smoother). Needs the CPU libraries on the disk. Heavy AGA demos run better than on the 68020. |
| 3 | `UseCleanAGA040JIT` | `clean_aga040jit.cfg` | 68040, JIT, AGA, RTG | Experimental. One demo crashed the system and another stopped animating, although The Engine runs a lot better. Not recommended in general. |
| 4 | `UseCleanDemosRTG` | `clean_demosrtg.cfg` | 68020, no JIT, ECS, RTG | For ECS demos. Frame skipping and relaxed blitter timing; RTG kept for Workbench. |
| 5 | `UseCleanAGARTGJIT` | `clean_agartgjit.cfg` | 68020, JIT, AGA, RTG | Experimental. The first profile with the JIT and the FPU JIT switched on, added to compare the JIT on the 68020 with the 68040 profiles. |

The summaries follow one pattern: CPU, JIT, chipset, RTG. The same wording is
used in the `Profile` menu and in `Profiles/README.txt`.

## Profiles for the older disk

| Script | What it does |
|---|---|
| `UseDemosRTG` | 68020, no JIT, ECS, RTG. For ECS demos. |
| `UseAGARTG` | 68020, no JIT, AGA, RTG. |
| `Use68040NoJIT` | 68040, no JIT, RTG. A fast Workbench with clean music. |

The `Old` folder holds earlier experiments that the profiles above replaced.

## Notes

- The JIT caused crackling music on this machine, so only profiles 3 and 5
  use it, and only as experiments.
- An ECS profile refuses AGA software ("needs AGA chipset"). Use an AGA
  profile for AGA demos.
- A 68040 profile needs the CPU libraries from the AmigaOS 3.2 CD, installed
  with the CD's own installer (see the tutorial). Without them the ROM warns
  that a CPU library is missing.
- Every profile uses an 8 MB RTG card (`gfxcard_size=8`). Other users have
  reported that larger sizes crash the box back to the Carousel, so leave it
  alone unless you have a reason. The size makes no difference to demos.
- No key is assigned to open the Amiberry menu. The profiles only allow it
  (`amiberry.ignore_gui=no`). F10 is the usual WHDLoad quit key, F1 to F9 are
  often used by games and trainers, and the keyboard has no F11 or F12. If you
  want a hotkey, add a line such as `amiberry.open_gui=<key>` to the
  configuration, with a single key that your games do not use. The box's
  Amiberry does not accept key combinations.
