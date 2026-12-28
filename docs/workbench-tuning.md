---
title: Fine-tuning Workbench
nav_order: 4.5
---

# Fine-tuning Workbench

Small things that make the finished stick nicer to use with only the pad and
the TV. None of them are needed for the tutorial to work.

## A profile menu on the desktop

The `Profile` script in `USB:Profiles` shows all profiles of the clean disk in
one requester, with the active one marked `=>`. Choose a number and it copies
that profile over `thea1200_clean.cfg`. As with every profile change, go back
to the Carousel with the button on the box and start the disk again for the
change to take effect.

![The Workbench desktop with the Profile icon in the top row and the profile requester open, showing four profiles with an arrow on number 2 and buttons 1 to 4 and Cancel](images/profile-menu.png)

Double-click the `Profile` icon in `USB:Profiles` to use it. The icon is a small
mixer panel with five sliders and is part of the repository. From a Shell:

| Command | What it does |
|---|---|
| `Execute USB:Profiles/Profile` | The same menu as the icon. |
| `Execute USB:Profiles/Profile list` | Prints the profiles as text and marks the active one. |
| `Execute USB:Profiles/Profile 2` | Makes profile 2 the active one, without a menu. |

The script finds the active profile by searching the configuration file for a
few characteristic lines (the CPU model, the chipset, the JIT and the frame
skipping), so it needs nothing beyond the standard AmigaDOS commands.

### Putting it on the desktop

A soft link keeps one copy of the script, on the stick, while the icon lives
on the Workbench disk. Open a Shell and run:

```
MakeLink Workbench:Profile USB:Profiles/Profile SOFT
Copy USB:Profiles/Profile.info Workbench:Profile.info
```

The icon now appears in the `Workbench` disk window. Select it and choose
**Icons, Leave Out** (Right-Amiga and L) to move it to the desktop proper.
**Icons, Put Away** (Right-Amiga and P) takes it back.

Soft links work on the Workbench disk because its filesystem supports them. They
do not work on `USB:`, which is a plain folder on the stick.
