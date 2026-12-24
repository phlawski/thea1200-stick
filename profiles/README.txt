TheA1200 profiles for the Workbench 3.2.2 disk
==============================================

All profiles use the same system disk, thea1200_wb322.vhd. A profile is just
a configuration file (.cfg). The machine reads the file called
thea1200_wb322.cfg (in the root of this stick) when it starts that disk from
the Carousel. Changing the CPU, memory or graphics settings therefore means
swapping that one file.

HOW TO SWITCH PROFILE
---------------------
1. In Workbench, open USB:Profiles and double-click one of the Use... icons.
2. A requester confirms which profile is now active.
3. Go back to the Carousel (use the button on the box) and start
   thea1200_wb322 again. A soft reset (Ctrl + both Amiga keys) is NOT enough:
   the configuration is only read when the disk is started from the Carousel.

THE PROFILES
------------
Use68020         68020, no JIT. RTG graphics, 32-bit addressing, large RAM.
                 Sound tweaks (no interpolation, no filter) and relaxed
                 blitter timing. Smooth music, good everyday choice.
                 This is the default.

Use68040         68040 with FPU and JIT. RTG, 8 MB graphics memory, large RAM.
                 The fastest Workbench. Music may crackle on this one.

Use68040NoJIT    As Use68040, but with the JIT turned off. Use it to find out
                 whether the JIT is what makes the sound crackle. No sound
                 tweaks.

UseDemos         68020 in 24-bit mode, ECS chipset, no RTG, 2 MB chip RAM and
                 8 MB fast RAM, frame skipping, blitter timing set to
                 automatic. Closest to a real A1200. Best for old demos such
                 as Batman Rises. Workbench has no high-colour RTG screens.

UseDemosRTG      As Use68020, but with the ECS chipset. The same demo-friendly
                 timing and frame skipping as UseDemos while keeping the RTG
                 screens. Recommended for demos: it performs like UseDemos
                 (tested with Desert Dream) and keeps the nice graphics.

UseDemos68040    As Use68040NoJIT, plus ECS chipset, relaxed blitter timing and
                 the sound tweaks from UseDemos. Demos on the faster 68040
                 model while keeping RTG. Test profile (try Batman Rises).

All profiles load the Kickstart 3.2 ROM from the stick (A1200.47.96.rom).

WHAT WE LEARNED
---------------
* The JIT is what made music crackle. A 68040 without JIT plays modules
  cleanly, so Use68040NoJIT is the best everyday Workbench profile.
* Old demos run best with demo timing: relaxed blitter settings and frame
  skipping (gfx_framerate=2). Frame skipping was the main cost on
  UseDemosRTG, not the RTG card. Use68040NoJIT was worse than UseDemos
  for Desert Dream (UseDemos68040 is still untested).
* Use68020 is a good all-round profile; UseDemos is the strictest, closest
  to a real A1200 (no RTG, 24-bit addressing).

FILES IN THIS FOLDER
--------------------
wb322_68020.cfg, wb322_68040.cfg, wb322_68040nojit.cfg, wb322_demos.cfg,
wb322_demosrtg.cfg, wb322_demos68040.cfg
    The profiles themselves. The Use... scripts copy one of them over
    USB:thea1200_wb322.cfg. You can edit these files on a computer.

Use68020, Use68040, Use68040NoJIT, UseDemos, UseDemosRTG, UseDemos68040
    The AmigaDOS scripts behind the icons. Each is three lines long and runs
    through C:IconX.

NOTES
-----
* The other disks in the root (thea1200_system, thea1200_work) have their own
  configuration files and are not affected by these profiles.
* The Carousel only finds a .cfg that has the same name as the .vhd it starts.
* If something goes wrong, copy a profile over USB:thea1200_wb322.cfg by
  hand (or on a computer).
