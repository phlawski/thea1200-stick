---
title: Demos to watch
nav_order: 4
---

# Demos to watch on TheA1200

A short list for showing friends. The demos come from the WHDLoad collection:
ECS/OCS ones in `USB:Stuff/Demos/WhdLoad/ECS-OCS/<first letter>/` and AGA ones
in `USB:Stuff/Demos/WhdLoad/AGA/`. They start from iGame or by double-clicking
the demo's icon.

Boot the system disk from the Carousel with the `UseCleanDemosRTG` profile for
ECS demos and `UseCleanAGARTG` for AGA demos (see [Profiles]({{ site.baseurl }}{% link profiles.md %})).

{: .note }
The scores are the author's subjective rating of how well a demo **runs** on the
TheA1200 (smoothness, sound, no crashes). They are **not** about how good the
demo is. They are relative to how the same demo runs in Amiberry on a MacBook
and on a real A600 with a PiStorm600, not to original hardware: most of these
demos were not seen on a real Amiga back in the day. Tested on firmware 1.0.5,
mostly on the older system disk. Spot checks on the clean 3.2.3 disk (9 Fingers,
Cuzco) behaved the same.

## Runs perfectly (10/10)

| Demo | Group | Year | Notes |
|---|---|---|---|
| Arte | Sanity | 1993 | |
| Elysium | Sanity | 1991 | Music by Jester. |
| Terminal Fuckup | Sanity | 1993 | Music by Jester. |
| Odyssey | Alcatraz | 1991 | |
| Lost World | Balance | 1992 | |
| Wayfarer | Spaceballs | 1992 | |
| 9 Fingers | Spaceballs | 1993 | |
| Mental Hangover | Scoopex | 1990 | |
| Virtual Harmony | Impact | 1994 | |
| The Wall | Kefrens | 1990 | |
| Mean Break Machine 2 | Tetragon | 1990 | |
| Madness 2 | Anarchy | 1991 | |
| Megademo (Alcatraz) | Alcatraz | 1988 | |
| Megademo (Phenomena) | Phenomena | 1989 | |
| Megademo 2 (Rebels) | Rebels | 1990 | A very 80s feel. |
| Megademo 7 | Kefrens | ? | |
| Megademo 8 | Kefrens | ? | |
| Enigma | Phenomena | ? | |
| Jesus On E's | ? | ? | |
| Roots 2 | ? | ? | |
| Infinite Dreams | Lunatics | ? | More of a music disk than a demo. |

## Good, with small problems

| Demo | Group | Year | Runs | Problem |
|---|---|---|---|---|
| State of the Art | Spaceballs | 1992 | 9/10 | Very good. A classic. |
| Copper Master | Angels | 1990 | 8/10 | Two or three slowdowns. |
| Hardwired | Crionics & Silents | 1991 | 10/10 | Crashes at the very end. |
| Obvious Disaster | Phenomena | 1990 | 10/10 | Great demo and music, but it crashes. |
| Rink A Dink | Lemon | 1993 | 6/10 | Big slowdowns in some parts, especially plasma-like colours. |

## AGA demos

Use the AGA profile: 68020 with RTG and the large RAM, frame skipping, no JIT.
A 68040 profile ran these much worse, and the JIT made things worse still.

| Demo | Group | Year | Runs | Notes |
|---|---|---|---|---|
| Cuzco | Oxygene | 1994 | 10/10 | Perfect. |
| Crazy Sexy Cool | Essence | 1995 | 9/10 | One small slowdown (tested on an earlier profile). |
| Origin | Complex | 1993 | 7/10 | Slowdowns in the same two spots. |

Not yet tried: most of the other AGA demos in `USB:Stuff/Demos/AGA Collection`
and `WhdLoad/AGA`.

## Tips

- Start with Arte, Odyssey, Elysium or Terminal Fuckup: they run cleanly all the
  way through.
- Elysium and Terminal Fuckup have music by Jester. More of his modules are in
  `USB:Extras/Modules/Jester`, to play in HippoPlayer.
- Hardwired and Obvious Disaster are worth showing, but warn people that they
  crash. Rink A Dink slows down in the plasma parts.
- If a demo misbehaves, try the other demo profile (the AGA one for an ECS demo,
  the ECS one for an AGA demo) and note the result. Cycle-exact settings made
  no difference in testing.
