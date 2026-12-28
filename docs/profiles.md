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

Each `Use...` script copies one profile over that file.

## How to switch profile

The quickest way for the clean disk is the `Profile` menu: double-click its
icon in `USB:Profiles`, choose a number, and carry on with step 3 below. See
[Fine-tuning Workbench](workbench-tuning.html) for the menu and for putting it
on the desktop. The older `Use...` scripts do the same one profile at a time:

1. In Workbench, open `USB:Profiles` and double-click one of the `Use...`
   icons, or run it from a Shell, for example
   `Execute USB:Profiles/UseCleanAGARTG`.
2. A requester confirms which profile is now active.
3. Go back to the Carousel with the button on the box and start the disk
   again. A soft reset (Ctrl and both Amiga keys) is **not** enough: the
   configuration is only read when the disk is started from the Carousel.

## Profiles for the clean disk

| Script | What it does |
|---|---|
| `UseCleanDemosRTG` | 68020, no JIT, ECS chipset, RTG kept for Workbench, frame skipping and relaxed blitter timing. For ECS demos. |
| `UseCleanAGARTG` | As above with the AGA chipset and heavier frame skipping. For AGA demos and games. |
| `UseCleanAGA040NoJIT` | As `UseCleanAGARTG` with a 68040 and FPU, no JIT, and lighter frame skipping (3 instead of 4: a little smoother, nothing else changes). Needs the CPU libraries on the disk (see the tutorial). In early tests heavy AGA demos ran better than on the 68020. |
| `UseCleanAGA040JIT` | As above with the JIT. Experimental: one demo crashed the system and another stopped animating. Not recommended. |

## Profiles for the older disk

| Script | What it does |
|---|---|
| `UseDemosRTG` | ECS demos with RTG. |
| `UseAGARTG` | AGA with RTG, 68020, no JIT. |
| `Use68040NoJIT` | 68040 with FPU and no JIT. A fast Workbench with clean music. |

The `Old` folder holds earlier experiments that the profiles above replaced.

## Notes

- The JIT caused crackling music on this machine, so every profile runs
  without it.
- An ECS profile refuses AGA software ("needs AGA chipset"). Use an AGA
  profile for AGA demos.
- A 68040 profile needs the CPU libraries from the AmigaOS 3.2 CD, installed
  with the CD's own installer (see the tutorial). Without them the ROM warns
  that a CPU library is missing.
