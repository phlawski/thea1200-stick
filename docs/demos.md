---
title: Demos to watch
nav_order: 4
---

# Demos to watch on TheA1200

Tested on TheA1200 firmware 1.0.5, which runs Amiberry 5.8.10, on a 16:9 Full HD
monitor with the picture almost always full screen.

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
demos were not seen on a real Amiga back in the day. Some of the earlier
ratings were made on the older system disk. Spot checks on the clean 3.2.3 disk (9 Fingers,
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

Use an AGA profile: RTG and the large RAM, frame skipping, no JIT. The ratings
below were made with the 68020 profile. On the clean disk, with the CPU
libraries installed, the 68040 without the JIT looks better for the heavy demos
(Explorer, The Engine) and the same for the others. On the older disk a 68040
profile ran these much worse. The JIT crashed one demo and froze animations in
another, although The Engine ran a lot better with it.

| Demo | Group | Year | Runs | Notes |
|---|---|---|---|---|
| Cuzco | Oxygene | 1994 | 10/10 | Perfect. |
| A1200 Demo | Complex | 1993 | 10/10 | No issues. It loops forever by design, and the F10 quit key from WHDLoad does not work on this one (minor). |
| Crazy Sexy Cool | Essence | 1995 | 9/10 | One small slowdown (tested on an earlier profile). |
| Origin | Complex | 1993 | 6/10 | Slowdowns in the same two spots. Some textures seem not to be drawn: they flash up for a split second now and then, so they should be there. The same on the 68020 and the 68040 without JIT. |
| Artificial Paradise | NGC | 1994 | 8/10 | Not bad overall, with one bigger slowdown. |
| The Animatunes | NGC | 1994 | 8.5/10 | One slowdown in one place, otherwise perfect. |
| Atome | Skarla | 1996 | 10/10 | Perfect. |
| Authentik | Skarla | 1995 | 10/10 | Perfect. |
| Baygon | Melon Dezign | 1993 | 10/10 | Perfect. |
| Beyond The Future | Union | 1994 | 10/10 | Perfect. |
| Big Time Sensuality | Axis | 1994 | 9/10 | Small slowdowns. |
| Blues Symphonies | Skarla | 1994 | 10/10 | A music disk with no big animations, so no surprise. |
| The Breath of the Muse | Chryseis & Poseidon | 1994 | 10/10 | Perfect. |
| Breathtaker | Virtual Dreams | 1994 | 8.5/10 | Many heavy animations that seem to render too slowly. The music is not affected, so it is still nice to watch. |
| Captured Dreams | The Black Lotus | 1997 | 9.5/10 | The animations could perform a little better, but they are very large, so it is surprising that it does the job so well. The `AGADec` folder is the same demo already unpacked: it plays the same and loads faster. |
| Control | Oxygene | 1995 | 10/10 | Perfect. |
| Darkside | The Black Lotus | 1996 | 10/10 | Perfect. The normal and the `Dec` folders behave the same. |
| Dirt | Mystic | 1994 | 10/10 | Perfect. |
| The Dog's Cogs | Nerve Axis | 1995 | 10/10 | A very cool music disk, so no surprise. |
| Empty Head | Rednex | 1993 | 10/10 | Perfect. |
| The Engine | Ramses | 1997 | 6/10 | A bit of a slideshow, but the music is not affected. The demo lets you choose 320x200 or 320x100: they perform about the same and 320x100 looks worse, so choose 320x200. It runs a lot better on the experimental 68040 JIT profile. |
| Explorer | Delight | 1994 | 4/10 | Many big slowdowns, and the music is badly affected. |
| Faktory | Virtual Dreams & Fairlight | 1995 | 9.5/10 | One small slowdown in one part. |
| Friday At Eight | Polka Brothers | 1994 | 1/10 | Only the music plays and the screen just changes colour. Something does not render at all. To be checked later, for example against a current Amiberry on a Mac. |
| Full Moon | Virtual Dreams & Fairlight | 1993 | 10/10 | Perfect. |
| Glow | The Black Lotus | 1996 | 7.5/10 | Not too bad, but some slowdowns. The music is affected at one slowdown spot. |
| Goa | The Black Lotus | 1996 | 10/10 | Perfect. |
| Harmagedon | Infect | 1993 | 10/10 | Perfect. |
| When We Ride On Our Enemies | Skarla | 1999 | 9.5/10 | Rated on the 68040 JIT profile, not the 68020 one: pretty much brilliant. The demo needs an FPU, which the 68040 profiles provide. |

### AGA demos without WHDLoad

`USB:Stuff/Demos/AGA Collection` holds plain Amiga demos, one folder per group.
They are started directly by double-clicking the demo's icon (an `.exe`), not
through WHDLoad or iGame. Same AGA profile.

| Demo | Group | Year | Runs | Notes |
|---|---|---|---|---|
| Extra Life | Abyss | 1998 | 10/10 | Looks great and runs very well. |

Not yet tried: most of the other demos in `WhdLoad/AGA` and
`AGA Collection`.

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
- Captured Dreams and Darkside come in two folders each: a normal one and one
  ending in `Dec`. The `Dec` one is the same demo already unpacked. It loaded
  faster for Captured Dreams, and made no noticeable difference for Darkside.
