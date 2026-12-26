# Building the stick from scratch

This walks through building the stick from nothing: an empty 64 GB USB stick,
a new TheA1200, an original AmigaOS 3.2 CD from Hyperion and a downloaded
CaffeineOS image. The result is a stick with a clean Workbench 3.2.3 system
disk, a large collection of WHDLoad games and demos, and switchable emulator
profiles.

The steps are written for macOS with Amiberry. Linux works the same way for
everything except the Amiberry install and the disk utility.

> **Status.** Every step below was done by hand and tested on a real
> TheA1200 (firmware 1.0.5). The two consolidated Amiga scripts
> (`Setup-System` and `Setup-Extras`) are the hand-run steps put into one
> file each; they have not yet been run end to end on a fresh disk. Report any
> step that fails.

Nothing in this repository is Amiga software. You supply the ROM, the
operating system, the games and the demos yourself, from media you own or
downloads you are licensed to use.

## 1. What you need

- A TheA1200 and a 64 GB USB stick (USB 3 recommended: a slow stick makes
  the whole machine slow).
- An original AmigaOS 3.2 CD. Register it on the Hyperion site to download
  the 3.2.1, 3.2.2, 3.2.2.1 and 3.2.3 updates. The 3.2.3 package contains the
  newer Kickstart (47.115).
- The CaffeineOS Storm disk image, downloaded from its project page. It is only
  the source of the games and demos, and it needs about 64 GB of free disk
  space as a file.
- A Mac with [Amiberry](https://github.com/BlitterStudio/amiberry), Python 3,
  `lha`, and [amitools](https://github.com/cnvogelg/amitools)
  (`pip install amitools`, which provides `rdbtool` and `xdftool`).
- Downloads for the post-install step (Section 5): Picasso96 2.0, MUI 3.8
  user package, the NList MUI classes, xadmaster, the iGame libraries,
  HippoPlayer, SysInfo, ReqTools and Directory Opus 5 (optional). The Glow
  icons are on the CD (see Section 6), so they need no download. WHDLoad and the Kickstart images for it come from the
  vendor's THEA1200 WHDLoad package.

Make one working folder and keep everything in it, for example
`~/thea1200-build/`. In the rest of this guide:

```
~/thea1200-build/
    cd/            the AmigaOS 3.2 CD, mounted here (not copied)
    updates/       the 3.2.x update archives, extracted
    share/         shown inside the emulated Amiga as Share:
    stuff/         the extracted games and demos, shown as Stuff:
    system.img     the system disk you build in Section 4
```

## 2. Get the games and demos out of CaffeineOS

CaffeineOS is distributed as a disk image (`.img`, about 64 GB as a file) that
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
WHDLoad "units" (one folder per game or demo, with its own icon).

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
| `igame` | `render.library`, `guigfx.library`, and an `mui` folder with the `.mcc` classes iGame needs |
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

### 4.2 The install configuration

In Amiberry create a configuration with:

- Model A1200, 68020, AGA, 2 MB chip RAM, 8 MB fast RAM.
- Kickstart: `kicka1200.rom` from the CD (47.96) for the install; it is
  replaced by 47.115 after the update.
- `system.img` as a hard file, bootable.
- Four floppy drives, because the update asks for several disks.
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

### 4.3 Install AmigaOS 3.2

1. Boot. The blank disk shows as `DH0:Uninitialized`.
2. Select it, choose Icons, Format Disk. Name it `Workbench` and use a quick
   format.
3. Open `AmigaOS3.2CD`, then Install, then StartHere. Follow its window:
   double-click `Install3.2` on the Workbench, then Install, then the
   language (English (British) was used here).
4. Say yes to the Glow icons when asked. That installs the nicer system icons.
5. When it asks for a reboot, first eject DF0 (Floppy drives tab), then press
   **Reboot** in Amiberry. **Reload** would restore the saved configuration
   and put the floppy back.

### 4.4 Update to 3.2.3

The 3.2.3 package is cumulative for 3.2, 3.2.1 and 3.2.2, so one update is
enough.

Double-clicking an ADF from a Mac folder fails with "Could not mount disk image
file". Put the disks into Amiberry's floppy drives instead:

```
DF0 Update3.2.3     DF1 Classes3.2.3     DF2 Extras3.2.3     DF3 Locale3.2.3-UK
```

Start the update. It later asks for `DiskDoctor3.2.3` (swap it into a drive
while the emulation is paused, then resume and retry; pick the 3.2.3 file,
not the 3.2.2 one) and for the Locale disk again. At the end it asks you to
remove all floppies: eject DF0 to DF3 and press **Reboot**.

Check About: it should say Workbench 3.2.3. Then switch the configuration to
`A1200.47.115.rom` from the update package (`ROMs/`), as the update notes
advise, and save it.

### 4.5 Daily-use configuration

Make a copy of the install configuration for everyday work and change:

- No floppies, and no CD drive.
- 68020, no JIT, AGA, 4 MB chip RAM, Zorro III RAM and an RTG card (Zorro III
  card, 64 MB).
- The extracted tree as a directory hard drive named `Stuff`.
- Display: 720 x 568, hires, full window, 4:3 aspect. Without this Amiberry
  opens a tiny window.

Do not use a 68040 or the JIT on this disk yet; see "Open problems".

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
`Picasso96` icon, choose Icons, Information, and add the tool type

```
BOARDTYPE=uaegfx
```

Save and reboot. ScreenMode now offers `UAE:` modes. Choose one and save.

Run `Execute Share:Setup-Extras` for ReqTools, HippoPlayer and SysInfo (they
appear under `Workbench:Programs`). For Directory Opus 5 open
`Share:dopus5` and double-click **Install DOpus5**. It is an Installer script,
so `Execute` does not work on it. Choose to start it manually.

One note from the install: the 3.2 installer keeps your previous startup
scripts in `SYS:Old`. It is harmless.

The "Roadshow demonstration version" popup some people see comes from the
network stack in `LIBS:bsdsocket.library` being asked for by a program. It is
stock 3.2 behaviour. Renaming that library (untested on this disk) should silence it if you never
use networking.

## 6. Prepare the games and demos for the stick

Two Workbench 3.2.3 quirks matter here.

**Hammer icons.** CaffeineOS drawers with the old large icon show as a
hammer. Replace every drawer icon with the Glow drawer, keep the `.info`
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
`find-unfriendly-units.py` lists the units that contain such names and
`pack-units.sh` packs those into `.lha` archives (kept in `Stuff/Packed`).
`make-missing-icons.py` adds drawer icons for unit folders that have none.
See the comments at the top of each script.

## 7. Write the stick

1. Format the stick as **exFAT**, MBR partition scheme, name `AMIGA`.
2. Copy to the root:
   - `A1200.47.115.rom`
   - `thea1200_clean.vhd`: your `system.img`, renamed
   - `thea1200_clean.cfg`: a profile from `profiles/` (start with
     `clean_agartg.cfg` or `clean_demosrtg.cfg`)
   - `Profiles/`: this repository's `profiles/` folder
   - `Stuff/`: the prepared tree from Section 6
   - the vendor files that came with the box, unchanged (`thea1200_system.*`,
     `thea1200_work.vhd`, `RTGPatch`, if you have them)
3. The repository does not track `.info` icon files, so the `Use...` scripts
   have no icon on a fresh stick. Run them from a Shell instead, for example
   `Execute USB:Profiles/UseCleanAGARTG`, or give each one an icon of your own.
4. The profile files contain the ROM path `/tmp/mnt/usb0/A1200.47.115.rom`
   and the line `filesystem2=rw,USB:USB:/tmp/mnt/usb0,-128`, which is how the
   stick appears as `USB:` inside the Amiga. Do not change them.
5. Delete the hidden files macOS adds, then eject:

   ```
   find /Volumes/AMIGA -name '._*' -delete
   cd ~ && diskutil eject /Volumes/AMIGA
   ```

Copying 180,000 small files through Finder is slow. The repository also
contains `write-image.sh`, which writes a prepared exFAT image to the stick
with `dd`. It uses `sudo` and a raw disk, so read it and change the checks
before you use it.

## 8. First boot on the box

1. Plug in the stick and start the box. It shows the Carousel.
2. Start `thea1200_clean.vhd` **from the Carousel's file browser**. The box
   only reads `thea1200_clean.cfg` when the disk is started that way; a soft
   reset does not re-read it.
3. Workbench 3.2.3 appears with `Stuff:` on the desktop. Start iGame from
   `Stuff:Games/WHDload` or `Stuff:Demos/WhdLoad`.
4. Switch profile from `USB:Profiles` (see `profiles/README.txt`), go back to
   the Carousel with the box button, and start the disk again.

## 9. What was learnt

- The JIT caused crackling music on the box. A 68020 or a 68040 without the
  JIT plays modules cleanly.
- Frame skipping, not the RTG card, was the main cost for demos. The AGA
  profile uses heavier frame skipping than the ECS one.
- Some old ECS demos crash or slow down on the box's Amiberry (5.8.10) but run
  well in a current Amiberry. Pandory1200's Amiberry Lite 5.9.6 was tested and
  was slower than the vendor's own with these profiles.
- The scores in `docs/Demos-to-watch.txt` are about how well a demo runs here,
  compared with the same demo in Amiberry on a Mac and on a real A600 with a
  PiStorm600. They say nothing about how good a demo is.

## 10. Open problems

- A 68040 profile for the clean disk. The CPU libraries from the CD's
  `MMULibs.adf` (`68040.library` and the others) made even a 68020 boot raise
  a Recoverable Alert, so they are left out.
- A few demos still crash at the end or run slowly (for example Hardwired and
  Obvious Disaster). They are probably limits of the box's Amiberry.
