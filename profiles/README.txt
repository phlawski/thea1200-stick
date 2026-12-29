TheA1200 profiles
=================

A profile is a configuration file (.cfg). The box reads the file with the
same name as the system disk, next to the disk, when the disk is started from
the Carousel:

    thea1200_clean.vhd   reads   thea1200_clean.cfg    (Workbench 3.2.3)
    thea1200_wb322.vhd   reads   thea1200_wb322.cfg    (older disk, optional)

Each Use... script copies one profile over that file.

HOW TO SWITCH PROFILE
---------------------
For the clean disk the quickest way is the Profile menu: double-click the
Profile icon in USB:Profiles, choose a number, then carry on with step 3.
In a Shell, "Execute USB:Profiles/Profile list" prints the profiles and marks
the active one. The Use... scripts below do the same one profile at a time:

1. In Workbench, open USB:Profiles and double-click one of the Use... icons.
2. A requester confirms which profile is now active.
3. Go back to the Carousel (use the button on the box) and start the disk
   again. A soft reset (Ctrl + both Amiga keys) is NOT enough: the
   configuration is only read when the disk is started from the Carousel.

PROFILES FOR THE CLEAN DISK (thea1200_clean.vhd, Kickstart 47.115)
------------------------------------------------------------------
UseCleanDemosRTG   68020, no JIT, ECS chipset, RTG kept for Workbench, frame
                   skipping and relaxed blitter timing. For ECS demos.
UseCleanAGARTG     As above with the AGA chipset and heavier frame skipping.
                   For AGA demos and games.
UseCleanAGA040NoJIT  RECOMMENDED. As UseCleanAGARTG with a 68040 and FPU, no JIT. Needs the
                   CPU libraries on the disk (see the tutorial). Heavy AGA
                   demos run better than on the 68020. Uses lighter
                   frame skipping (3 instead of 4): a little smoother.
UseCleanAGA040JIT  As above with the JIT. Experimental: one demo crashed the
                   system and another stopped animating. Not recommended.
UseCleanAGARTGJIT  UseCleanAGARTG with the JIT switched on: a 68020 with the
                   JIT, AGA, RTG. Experimental, for comparing the JIT on the
                   68020 with the 68040 profiles.

PROFILES FOR THE OLDER DISK (thea1200_wb322.vhd, Kickstart 47.96)
-----------------------------------------------------------------
UseDemosRTG        ECS demos with RTG.
UseAGARTG          AGA with RTG, 68020, no JIT.
Use68040NoJIT      68040 with FPU and no JIT. A fast Workbench with clean music.

The Old folder holds earlier experiments that were replaced by the profiles
above. They still work: copy one of the .cfg files over the active .cfg by
hand if you want to try one.

NOTES
-----
- The JIT caused crackling music on this machine, so only the two
  experimental JIT profiles use it.
- An ECS profile refuses AGA software ("needs AGA chipset"): use an AGA
  profile for AGA demos.
- A 68040 profile needs the CPU libraries from the AmigaOS 3.2 CD, installed
  with the CD's own installer (see the tutorial). Without them the ROM warns
  that a CPU library is missing.
