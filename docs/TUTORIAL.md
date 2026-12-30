---
title: Build the stick
nav_order: 2
---

# Building the stick from scratch

This walks through building the stick from nothing: an empty 64 GB USB stick,
a new TheA1200, an original AmigaOS 3.2 CD from Hyperion and a collection of
WHDLoad games and demos. The collection can come from a downloaded CaffeineOS
image, as in this guide, or be your own. The result is a stick with a clean
Workbench 3.2.3 system disk, the games and demos, and switchable emulator
profiles.

The steps are written for macOS with Amiberry. Linux works the same way for
everything except the Amiberry install and the disk utility.

> **Status.** The whole guide was followed from a blank disk and the result
> was tested on a real TheA1200 (firmware 1.0.5). Report any step that fails.

Nothing in this repository is Amiga software. You supply the ROM, the
operating system, the games and the demos yourself, from media you own or
downloads you are licensed to use.

## 1. What you need

- **This repository on your computer.** The guide uses its scripts, Amiberry
  templates and profiles by relative path (`scripts/`, `amiberry/`,
  `profiles/`), so run the commands from inside the checkout:

  ```
  git clone https://github.com/phlawski/thea1200-stick.git
  cd thea1200-stick
  ```

  Without Git, use the green Code button on the repository page and choose
  Download ZIP, then unpack it.
- A TheA1200 and a 64 GB USB stick (USB 3 recommended: a slow stick makes
  the whole machine slow).
- An original AmigaOS 3.2 CD. Register it on the Hyperion site to download
  the 3.2.1, 3.2.2, 3.2.2.1 and 3.2.3 updates. The 3.2.3 package contains the
  newer Kickstart (47.115).
- Games and demos in WHDLoad format. Either the CaffeineOS Storm disk image,
  downloaded from the [4everamiga](https://4everamiga.net/index.html) site, or
  your own collection (see Section 2). The CaffeineOS image needs about 64 GB
  of free disk space as a file. It is a big and slow download, so if you use
  it, start it first and do the other preparation while it runs.
- A Mac with [Amiberry](https://github.com/BlitterStudio/amiberry), Python 3,
  `lha`, and [amitools](https://github.com/cnvogelg/amitools)
  (`pip install amitools`, which provides `rdbtool` and `xdftool`).
- Downloads for the post-install step (Section 5), listed below.

| Software | Where to get it |
|---|---|
| Picasso96 2.0 | [Aminet: Picasso96.lha](https://aminet.net/driver/video/Picasso96.lha) |
| MUI 3.8 user package | [Aminet: mui38usr.lha](https://aminet.net/util/libs/mui38usr.lha) |
| NList MUI classes 0.128 | [GitHub: amiga-mui/nlist, release 0.128](https://github.com/amiga-mui/nlist/releases/tag/0.128) (the asset `MCC_NList-0.128.lha`) |
| xadmaster | [Aminet: xadmaster020.lha](https://aminet.net/util/arc/xadmaster020.lha) |
| ReqTools | [Aminet: ReqToolsUsr.lha](https://aminet.net/util/libs/ReqToolsUsr.lha) |
| HippoPlayer | [Aminet: hippoplayer.lha](https://aminet.net/mus/play/hippoplayer.lha) and [hippoplayerupdate.lha](https://aminet.net/mus/play/hippoplayerupdate.lha) |
| SysInfo | [the SysInfo website](http://sysinfo.d0.se) |
| Directory Opus 5 (optional) | [GitHub: BlitterStudio/dopus5, releases](https://github.com/BlitterStudio/dopus5/releases) (the AmigaOS 3 archive, `DOpus5_os3`) |
| WHDLoad and the Kickstart images for it | the vendor's [THEA1200 WHDLoad page](https://retrogames.biz/support/thea1200/whdload/) |
| iGame, the game launcher (optional, see below) | [GitHub: MrZammler/iGame, releases](https://github.com/MrZammler/iGame/releases). The CaffeineOS tree already contains a copy. |
| iGame libraries (`render.library`, `guigfx.library`, three `.mcc` classes) | from the CaffeineOS image if you use it, otherwise from Aminet, see below |

The Glow icons are on the CD (see Section 6), so they need no download.

**iGame and its libraries.** iGame lists the games and starts them. With the
CaffeineOS games it is already in the tree (`Games/WHDload/iGame`), and this
guide takes its libraries from CaffeineOS too. With your own games you install
it yourself: put the `iGame` folder from the release archive into
`Stuff/Games/WHDload/` (it can sit anywhere; this is where the guide expects
it). It needs MUI 3.8 and the NList classes (Section 5 installs both) and
`TextEditor.mcc`, which you put into `share/igame/mui/` (Section 3).
`guigfx.library`, `render.library`, `Guigfx.mcc` and `Urltext.mcc` are
optional: without them iGame still works, with the "No GuiGfx" setting and no
scaled screenshots. The setup script copies whichever of them it finds in
`share/igame/` and skips the ones that are missing. Aminet has them:
[guigfxlib](https://aminet.net/dev/misc/guigfxlib.lha),
[renderlib](https://aminet.net/dev/misc/renderlib.lha),
[MCC_Guigfx](https://aminet.net/dev/mui/MCC_Guigfx.lha),
[MCC_Urltext](https://aminet.net/dev/mui/MCC_Urltext.lha) and
[MCC_TextEditor_68k](https://aminet.net/dev/mui/MCC_TextEditor_68k.lha). Only
the iGame copy from CaffeineOS has been tested on the box, so treat the
current release as untested.

If you use CaffeineOS, the libraries come from its system partition (`SDH0`).
Export and extract it the same way as in Section 2:

```
rdbtool CaffeineOS_rdb.img export SDH0 sdh0.img
python3 extract.py extract sdh0.img -d Libs System -o ~/thea1200-build/caffeine-system
```

and copy these files into the `igame` folder of `Share:` (Section 3):

| From the CaffeineOS partition | Into `share/igame/` |
|---|---|
| `Libs/render.library`, `Libs/guigfx.library` | the same names |
| `System/MUI/Libs/mui/Guigfx.mcc`, `TextEditor.mcc`, `Urltext.mcc` | `mui/` |

Make one working folder and keep everything in it, for example
`~/thea1200-build/`. In the rest of this guide:

```
~/thea1200-build/
    cd/            the AmigaOS 3.2 CD, mounted here (not copied)
    updates/       the 3.2.3 update package, extracted:
                     ADFs/  Update3.2.3.adf, Classes3.2.3.adf, Extras3.2.3.adf,
                            Locale3.2.3-UK.adf, DiskDoctor3.2.3.adf
                     ROMs/  A1200.47.115.rom
    share/         shown inside the emulated Amiga as Share:
    stuff/         the extracted games and demos, shown as Stuff:
    system.img     the system disk you build in Section 4
```

## 2. Get the games and demos

The stick only needs one folder tree, `Stuff/`, which the Amiga sees as
`Stuff:`. Nothing else depends on where its contents come from, so use
whichever option suits you, or both.

**Your own games and demos.** Skip the rest of this section and build the same
layout yourself, with one folder per WHDLoad game or demo (the folder holds the
`.slave` file and the game data):

```
Stuff/
    Games/WHDload/    AGA/, ECS-OCS/, NTSC/, ... each split into 0, A to Z
    Demos/WhdLoad/
    Music/
```

Only `Games/WHDload` and `Demos/WhdLoad` matter for iGame. The letter folders
are a convention to keep each folder small, not a requirement. Put the tree in
`~/thea1200-build/stuff` and carry on with Section 3.

**CaffeineOS.** CaffeineOS is distributed as a disk image (`.img`, about 64 GB as a file) that
is normally written to an SD card for a PiStorm. You do not need an SD card or
a PiStorm: use the downloaded image file directly. It holds a PFS3 partition,
which macOS cannot mount. [amiga-pfs3-extract](https://github.com/phlawski/amiga-pfs3-extract)
reads it without any Amiga hardware:

```
python3 extract.py prepare CaffeineOS.img
rdbtool CaffeineOS_rdb.img info
rdbtool CaffeineOS_rdb.img export SDH1 sdh1.img
python3 extract.py extract sdh1.img -d Games Demos Music -o ~/thea1200-build/stuff
```

The output is a plain folder tree with `Games` and `Demos`, each full of
WHDLoad "units" (one folder per game or demo, with its own icon). It is the
`stuff` folder of Section 1.

## 3. Prepare the `Share:` folder

Amiberry can show a folder on your Mac as a drive inside the emulated Amiga.
This guide uses one such shared folder, called `Share:`, to hand the Amiga
everything it needs: the downloads and the setup scripts. You do not have to
type long commands into the emulator; you run a script from the folder. Put these into `~/thea1200-build/share/`:

| Folder | Contents |
|---|---|
| `p96full/Picasso96Install` | the unpacked Picasso96 2.0 package |
| `vendor/THEA1200` | the vendor WHDLoad package (`whdboot/WHDLoad`, `Kickstarts/`) |
| `xad` | the unpacked xadmaster package (`Libs/xadmaster.library`, `Libs/xad`, `Libs/xadSpecial`) |
| `mui/mui` | the unpacked MUI 3.8 user package |
| `nlist/MCC_NList` | MCC_NList 0.128 (GitHub `amiga-mui/nlist`, release 0.128) |
| `igame` | `render.library`, `guigfx.library`, and an `mui` folder with the `.mcc` classes iGame needs (see Section 1 for what is optional) |
| `reqtools`, `hippo`, `SysInfo`, `dopus5` | the unpacked programs, for `Setup-Extras` |

Copy `scripts/amiga/Setup-System` and `scripts/amiga/Setup-Extras` into
`share/` too.

Workbench hides any folder that has no matching `.info` file. Give every
folder in `share/` a drawer icon from the Mac side, using the Glow drawer
from the CD (unpacked as described in Section 6; the file is
`Prefs/Env-Archive/Sys/def_drawer.info`):

```
for d in */; do cp /path/to/def_drawer.info "${d%/}.info"; done
```

## 4. Build the system disk in Amiberry

### 4.1 A blank disk

Make a 2 GiB image with one bootable partition:

```
rdbtool -f -t DOS3 system.img create size=2Gi + init + add free name=DH0 bootable=true
```

### 4.2 The Amiberry configurations

The repository ships three Amiberry configurations as templates in
`amiberry/`, and a script that fills in your own folders and writes them into
Amiberry's configuration folder (after you have mounted the CD, below):

```
scripts/make-amiberry-configs.sh ~/thea1200-build ~/thea1200-build/stuff
```

It creates `Build-Install` (used in 4.3), `Build-Update` (4.4) and
`Build-Daily` (daily use, 4.5). Restart Amiberry so they appear in its list.

If you would rather build the install configuration yourself, it is:

- Model A1200, 68020, AGA, 2 MB chip RAM, 8 MB fast RAM.
- Kickstart: `kicka1200.rom` from the CD (47.96).
- `system.img` as a hard file, bootable.
- Four floppy drives, enabled explicitly (`floppy0type=0` to `floppy3type=0`;
  `nr_floppies` alone leaves DF2 and DF3 disabled), because the update asks for
  several disks. `Install3.2.adf` is in DF0.
- The mounted CD (see below) as a **read-only directory** hard drive named
  `AmigaOS3.2CD`. The installer looks for that exact volume name. Amiberry's
  emulated CD drive gave only a black screen, so do not use it.
- `share/` as a directory hard drive named `Share`.

Mount the CD on the Mac. Put the disc in a drive, or, if you work from the
CD image in the registered download (`AmigaOS-3.2-full.lha`), attach the
`AmigaOS3.2CD.iso` it contains:

```
mkdir -p ~/thea1200-build/cd
hdiutil attach -readonly -nobrowse -mountpoint ~/thea1200-build/cd AmigaOS3.2CD.iso
```

Use that mounted folder for the `AmigaOS3.2CD` drive, and put
`ADF/Install3.2.adf` from it in DF0. Every ADF mentioned later is in the same
`ADF` folder.

Amiberry may start full screen and show only a black screen for several
seconds before the Workbench appears. Wait for it.

### 4.3 Install AmigaOS 3.2

1. Boot. The blank disk shows as `DH0:Uninitialized`.
2. Select it, choose Icons, Format Disk. Name it `Workbench`, leave the
   defaults (Put Trashcan, Fast File System and International Mode ticked;
   Directory Cache and Long File Names unticked) and press Quick Format.

   ![The Format dialog for DH0 with the default options and the name Workbench](images/format-dh0.png)

3. Open `AmigaOS3.2CD`, then Install, then StartHere. **Do not skip this**: it
   sets up the assigns that let the installer find its files on the CD. If you
   start `Install3.2` without it, the installer asks you to insert a Locale disk. Its window then tells you to
   double-click `Install3.2` on the Workbench, then Install, then the
   language (English (British) was used here). The installer then asks for the
   installation mode: keep **Novice User** (the default) and press Proceed
   With Install.

   ![The installer's first screen offering Install Release 3.2, Update Languages, Install GlowIcons and Install CPU Support Libraries](images/install-choices.png)

   Choose **Install Release 3.2**. The other choices are for later.

   ![The Install3.2 disk window with Install, HDTools, Storage and Shell icons, and the AmigaOS3.2CD volume on the desktop](images/install-3.2-workbench.png)

4. Say yes to the Glow icons when asked. That installs the nicer system icons.
5. When the installer says it is complete and asks you to remove all floppy
   disks, press **F12** to pause the emulation and open Amiberry's menu, eject
   DF0 in the Floppy drives tab, and resume. Then press **Proceed** in the
   installer: it reboots the emulated Amiga by itself. Do not use Amiberry's
   **Reload**, which restores the saved configuration and puts the floppy back.
   When the Amiga has restarted into the new Workbench, quit the emulation: the
   update needs a different configuration.

   ![The installer reporting that the installation of Release 3.2 is complete and asking for the floppy disks to be removed](images/install-complete.png)

### 4.4 Update to 3.2.3

The 3.2.3 package is cumulative for 3.2, 3.2.1 and 3.2.2, so one update is
enough.

Start the update with the `Build-Update` configuration from 4.2. It is ready
to use, and you do not have to insert anything by hand. It already has:

- `A1200.47.115.rom` from the update package (`ROMs/`) as the Kickstart, as
  Hyperion advises. With the older 47.96 ROM from the CD the installer asks for
  an extra "Modules" disk and for your machine model, and a wrong model leaves
  the disk unbootable. With the 3.2.3 ROM it never asks.
- the same `system.img`, the `AmigaOS3.2CD` directory drive and `Share`.
- the four update disks in the floppy drives:

```
DF0 Update3.2.3     DF1 Classes3.2.3     DF2 Extras3.2.3     DF3 Locale3.2.3-UK
```

If you build the configuration yourself, put the disks into the drives in the
configuration, **before the emulation starts**. Double-clicking an ADF from a
Mac folder fails with "Could not mount disk image file". Amiberry also shows a
red note ("Changes to connected floppy drives require resetting the emulated
Amiga before AmigaOS can detect them") if you load a disk into an empty drive
while the emulation is running, and the Amiga then never sees that disk. Only a
drive that already had a disk when the emulation started can have its disk
swapped later. Save the configuration, quit the emulation and start it again.

Once Workbench is up, open the `Update3.2.3` disk and start its installer.

![The update installer's first screen: it updates 3.2(.1-2) installations to Release 3.2.3](images/update-start.png)

It later stops and asks for `DiskDoctor3.2.3`:

![The installer asking for the Amiga DiskDoctor disk version 3.2.3 in any floppy drive](images/update-diskdoctor-prompt.png)

Swap it into DF3: press F12, use DF3's eject button, choose the new file
(`updates/ADFs/DiskDoctor3.2.3.adf`) with its `...` button, resume, then press
Proceed. Pick the 3.2.3 file, not the 3.2.2 one. Never press Reload: it restarts the Amiga and interrupts the
update. The installer asks for the Locale disk again later, so swap
`Locale3.2.3-UK` back into DF3.

![The installer asking for the Amiga Locale 3.2.3-UK disk in any floppy drive](images/update-locale-prompt.png)

At the end it asks you to remove all floppies: eject DF0 to DF3 and press
**Proceed** (or Reboot, if it asks for one).

![The installer reporting that Update 3.2.3 is complete and that the Amiga must be rebooted](images/update-complete.png)

Do not interrupt the update. A half-applied update can leave a disk that boots
to a plain Shell with "LoadModule failed". If that happens, start again from
Section 4.1 with a blank disk.

Check About: it should say Release 3.2.3, Kickstart 47.115 and Workbench 47.5.

![The About window showing Release 3.2.3, Kickstart version 47.115 and Workbench version 47.5](images/about-3.2.3.png)

### 4.5 Daily-use configuration

Use the `Build-Daily` configuration. It differs from the install one in that it
has:

- No floppies and no CD drive.
- The 3.2.3 ROM (`A1200.47.115.rom`).
- 68020, no JIT, AGA, 4 MB chip RAM, 128 MB Zorro III RAM and an RTG card
  (Zorro III card, 64 MB).
- The extracted tree as a directory hard drive named `Stuff`.
- Display: 720 x 568, hires, full window, 4:3 aspect. Without this Amiberry
  opens a tiny window.

The JIT is not recommended. The recommended profile for AGA demos and games is
a 68040 without the JIT, which needs the CPU libraries: see "Install the CPU
libraries" in Section 5.

## 5. Post-install setup

A fresh 3.2.3 has no RTG library, no WHDLoad, no MUI, and no way to see
`Stuff:`. Open a Shell and run:

```
Execute Share:Setup-System
```

It installs, in order:

1. The Picasso96 files needed for the emulated RTG card, copied by hand
   because the real Picasso96 installer is far too slow in the emulator.
2. WHDLoad, the vendor Kickstart images and xadmaster.
3. MUI 3.8 and the NList classes iGame needs (plus the `MUI:` assign and
   adding `MUI:Libs` to the library path, without which MUI reports "Failed
   to open muilocale.library").
4. Lines in `S:User-Startup` that assign `MUI:` and map `Stuff:` to
   `USB:Stuff` when no `Stuff:` volume exists (on the Mac it is a mounted
   folder, on the box it lives on the stick).
5. A `Programs` drawer with its icon.

Then do one thing by hand: open `Workbench:Devs/Monitors`, select the
`Picasso96` icon and choose Icons, Information. Open the **Icon** tab. The Tool
types list has no "New" button: click inside the empty list and type the line
directly, then press Return and click **Save**. The tool type is

```
BOARDTYPE=uaegfx
```

![The Information window of the Picasso96 monitor file, Icon tab, with the tool type BOARDTYPE=uaegfx typed into the list](images/picasso96-tool-type.png)

Save and reboot. ScreenMode now offers `UAE:` modes. Choose one and save.

Run `Execute Share:Setup-Extras` for ReqTools, HippoPlayer and SysInfo (they
appear under `Workbench:Programs`). For Directory Opus 5 open
`Share:dopus5` and double-click **Install DOpus5**. It is an Installer script,
so `Execute` does not work on it. Choose to start it manually.

SysInfo is a quick check that the daily configuration did what it should. It
should report Kickstart 47.115, an AGA chipset, a 68020 and 128 MB of fast
memory. SysInfo's "Questionable! JIT?" comment on the CPU line is expected: the
emulated CPU is not a real one, and the configuration has the JIT switched off.

![SysInfo showing Kickstart 47.115, AGA Alice and Lisa chips and a 68020 with a 68882](images/sysinfo-main.png)

![SysInfo's memory page showing 128 MB of 32-bit fast RAM starting at $40000000](images/sysinfo-memory.png)

One note from the install: the 3.2 installer keeps your previous startup
scripts in `SYS:Old`. It is harmless.

### Install the CPU libraries

The recommended profile, a 68040 without the JIT, needs this step. A stick that
only uses the 68020 profiles works without it, but then you miss the profile
that runs heavy AGA demos best.

Without a CPU library, a 68040 profile makes the 3.2 ROM complain that "a 68040
or 68060 processor was found, but a corresponding CPU library is missing". The
library comes from the 3.2 CD, and it has to be installed with the CD's own
installer. Copying the files by hand made even a 68020 boot raise an alert.

1. Start Amiberry with a 68020 configuration that has the CD mounted (like
   `Build-Install`, but with the 3.2.3 ROM and your finished system disk).
2. Open `AmigaOS3.2CD`, then Install, then StartHere, then `Install3.2`, and
   choose the language and Novice User as before.
3. On the first screen choose **Install CPU Support Libraries**.

   ![The installer's first screen with Install CPU Support Libraries selected](images/cpu-libs-choice.png)

   It offers MMULibs 46.21 for the `Workbench:` partition: answer Yes.

   ![The installer announcing MMULibs 46.21 for the Workbench: partition and asking whether this is correct](images/cpu-libs-mmulibs.png)

   Choose **Other** as the CPU card maker, and follow the prompts.

   ![The installer asking for the manufacturer of the CPU card, with Other selected](images/cpu-libs-card-maker.png)

4. Eject the floppies when asked and proceed. The Amiga reboots into the same
   Workbench, and a 68020 start still works.

Then use the profile `UseCleanAGA040NoJIT` from `profiles/` (the JIT variant,
`UseCleanAGA040JIT`, is experimental). On the box, without the JIT, heavy AGA demos run better than on
the 68020, although SysInfo's speed figures are much lower. With the JIT, one
demo crashed the whole system and another stopped animating, although The
Engine ran a lot better. So use the no-JIT one.

## 6. Prepare the games and demos for the stick

Two Workbench 3.2.3 quirks matter here.

**Hammer icons.** CaffeineOS drawers with the old large icon show as a
hammer. (Your own games only need this step if their drawers have no icon or
the same old icons.) Replace every drawer icon with the Glow drawer, keep the `.info`
files (Workbench hides folders without one), and give every `iGame.info` a
proper tool icon. The shipped `iGame.info` files are plain PNG files, so
Workbench asks "Execute a file" instead of starting iGame.

The Glow icons come from the CD: unpack `ADF/GlowIcons3.2.adf` with
`xdftool`, then run the script:

```
xdftool ~/thea1200-build/cd/ADF/GlowIcons3.2.adf unpack ~/thea1200-build/glow
scripts/prepare-stuff.sh ~/thea1200-build/stuff ~/thea1200-build/glow/GlowIcons3.2 backup.tar
```

The script keeps a tar backup of the replaced drawer icons.

**Illegal names.** exFAT cannot store file names containing `: * ? " < > |`.
`scripts/find-unfriendly-units.py` lists the units that contain such names and
`scripts/pack-units.sh` packs those into `.lha` archives (kept in
`Stuff/Packed`). `scripts/make-missing-icons.py` adds drawer icons for unit
folders that have none.
See the comments at the top of each script.

## 7. Write the stick

1. Format the stick as **exFAT**, MBR partition scheme, name `AMIGA`.
2. Copy to the root:
   - `A1200.47.115.rom`
   - `thea1200_clean.vhd`: your `system.img`, renamed
   - `thea1200_clean.cfg`: a profile from `profiles/`. Start with
     `clean_aga040nojit.cfg`, the recommended one (it needs the CPU libraries
     from Section 5). `clean_agartg.cfg` is the 68020 fallback, and
     `clean_demosrtg.cfg` is for ECS demos.
   - `Profiles/`: this repository's `profiles/` folder
   - `Stuff/`: the prepared tree from Section 6
   - the vendor files that came with the box, unchanged (`thea1200_system.*`,
     `thea1200_work.vhd`, `RTGPatch`, if you have them)
3. The `Profile` menu script comes with its own icon (`Profile.info`), so
   double-click it to switch profile. The repository does not track any other
   `.info` icon files, so the older `Use...` scripts have no icon on a fresh
   stick. Run them from a Shell instead, for example
   `Execute USB:Profiles/UseCleanAGARTG`, or give each one an icon of your own.
   See [Fine-tuning Workbench](workbench-tuning.html) for putting `Profile` on
   the desktop.
4. The profile files contain the ROM path `/tmp/mnt/usb0/A1200.47.115.rom`
   and the line `filesystem2=rw,USB:USB:/tmp/mnt/usb0,-128`, which is how the
   stick appears as `USB:` inside the Amiga. Do not change them.
5. Delete the hidden files macOS adds, then eject:

   ```
   find /Volumes/AMIGA -name '._*' -delete
   cd ~ && diskutil eject /Volumes/AMIGA
   ```

Copying 180,000 small files through Finder is slow. The repository also
contains `scripts/write-image.sh`, which writes a prepared exFAT image to the
stick with `dd`: `scripts/write-image.sh IMAGE DISK`. It uses `sudo` and a raw
disk, so read it and change the checks (it expects a particular USB stick)
before you use it.

## 8. First boot on the box

1. Plug in the stick and start the box. It shows the Carousel.
2. Start `thea1200_clean.vhd` **from the Carousel's file browser**. The box
   only reads `thea1200_clean.cfg` when the disk is started that way; a soft
   reset does not re-read it.
3. Workbench 3.2.3 appears with the stick on the desktop as `USB:`. `Stuff:`
   is an assign to `USB:Stuff`, so it does not show as an icon, but iGame and
   the file requesters find it. Start iGame from `Stuff:Games/WHDload` or
   `Stuff:Demos/WhdLoad`. With your own games, add those folders under
   Settings, Game Repositories and run Actions, Scan Repositories once. Do not
   scan again over a list that already has entries: the old entries stay and
   the scan adds the games again, so every title shows twice, the second time
   as "Title [1]". To rebuild the list, delete its `gameslist.csv` first (this
   also loses play counts and favourites).
   iGame's menu shortcuts (Right Amiga plus a letter) only work while the
   pointer is outside the game list, because the list takes the key presses
   first; park the pointer on the title bar.
4. Switch profile from `USB:Profiles` (see `profiles/README.txt`), go back to
   the Carousel with the box button, and start the disk again.
5. Shut the box down from the Carousel (Settings, Shutdown device), then check
   the stick on the Mac before copying anything to it:
   `diskutil verifyVolume /Volumes/AMIGA`. If it reports "too many clusters
   for its size", run `diskutil repairVolume /Volumes/AMIGA`. See "Open
   problems" for why.

![A photograph of the TheA1200 running the clean Workbench 3.2.3 disk on a monitor: the About window, a WHDLoad drawer and iGame with its demo list](images/thea1200-running-clean-disk.jpg)

The photograph shows the finished result on the box itself: Workbench 3.2.3
with Kickstart 47.115, the WHDLoad drawer, iGame listing the demos, and
Directory Opus 5 installed.

## 9. What was learnt

- The JIT caused crackling music on the box. A 68020 or a 68040 without the
  JIT plays modules cleanly.
- Frame skipping, not the RTG card, was the main cost for demos. The AGA
  profile uses heavier frame skipping than the ECS one.
- Some old ECS demos crash or slow down on the box's Amiberry (5.8.10) but run
  well in a current Amiberry. Pandory1200's Amiberry Lite 5.9.6 was tested and
  was slower than the vendor's own with these profiles.
- The steps in this tutorial were followed from a blank disk to a working stick
  on 27 December 2026, and the resulting disk was tested on the box: an AGA
  demo (Cuzco) and an ECS demo (9 Fingers) both run with the AGA profile.
- The scores in `docs/Demos-to-watch.txt` are about how well a demo runs here,
  compared with the same demo in Amiberry on a Mac and on a real A600 with a
  PiStorm600. They say nothing about how good a demo is.

## 10. Open problems

- **The box trims the system disk and can damage the stick's file system.**
  Seen on firmware 1.0.5: after a session the box cut `thea1200_clean.vhd`
  from 2 GiB to about 1.09 GB. It removes empty space from the end of the
  file, so the Amiga disk itself is not harmed, but it leaves the exFAT
  cluster chain longer than the file. macOS then reports "too many clusters
  for its size" and says the stick was not ejected properly. A repair with
  `diskutil repairVolume` fixes it and changes no file content. The manual
  does not mention this behaviour. As a workaround, the author is trying to
  pad the file back to 2 GiB with a non-zero marker in its last sector, so
  there is nothing to trim. That is not confirmed yet.
  The same disk also showed errors inside the Amiga: copying a small program
  (about 20 files) to the Workbench disk failed with "Workbench has a write
  error on disk block 2135296", later with a read error on the next block, and
  left a folder that could not be deleted. That block is just before the end
  of the trimmed file, so the two problems may be connected, but this is not
  confirmed either.
- The 68040 profile without the JIT has been tested on many demos and is the
  best choice for heavy AGA demos. The JIT variant stays experimental: it
  crashed the box on one demo and froze animations in another, although The
  Engine ran a lot better with it.
- **There is no 68060 on the box.** The box runs Amiberry-Lite 5.8.10 (built
  in July 2025, with SDL 2.0.10 and the `malifb` video driver, as its About
  screen shows). Its configuration screen has no 68060 option, so a
  configuration with `cpu_model=68060` cannot start: the screen stays black
  and the green LED never lights, although the Carousel still works. Tools
  that offer a 68060, such as the community configurator, produce files that
  firmware 1.0.5 cannot run. Use the 68040 profile instead.
- A few demos still crash at the end or run slowly (for example Hardwired and
  Obvious Disaster). They are probably limits of the box's Amiberry.
- Some games from CaffeineOS that are not WHDLoad packages (plain game
  folders) do not start, mostly because libraries they need are missing on the
  clean disk. They are not fixed yet.
