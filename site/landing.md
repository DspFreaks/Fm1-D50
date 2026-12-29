# Fm1-D50

Fm1-D50 is DspFreaks' edition of the Roland D-50 for the M-VAVE FM-1. It plays the D-50's sound with its own engine
(PicoFaceD5) at the D-50's 32 kHz, in stereo, with the D-50's chorus, EQ and reverb, every key mode and Chase Play.
It shows the D-50's own LCD, or its own patch view with LED meters.

![The patch view on the FM-1: I-11 in an ice-blue chip, DUAL, the name Fantasia large, and LED meters for the voices and the CPU](img/screen-playing.png "Fm1-D50 on the FM-1's screen")

This is version {{VERSION}}. You install it at your own risk, and the installer can put M-VAVE's own firmware back.

- [Install](install/) it from Chrome or Edge, with the FM-1 connected by USB.
- **Load your D-50 sounds** with the Fm1-D50 editor: until then the FM-1 shows "No sounds yet".
- [Back up](backup/) what the FM-1 has saved before you install.
- [Download {{PKG}}](firmware/{{PKG}}) to use the command-line installer: `python3 tools/fm1_install.py {{PKG}}`.

**Open them:** [Editor Lite](https://fm1-d50-lite.pages.dev) (free) · [Editor Pro](https://fm1-d50-pro.pages.dev)

## Your D-50 data

The D-50's samples and patches belong to Roland, so they are not on this page. Load them with the Fm1-D50 editor
(the free Lite is enough): choose the dumps of your own D-50's ROMs and a `.syx` bank, and write them to the FM-1 from its
FM-1 tab. Everything stays on your computer; nothing is uploaded. Updating the firmware doesn't erase them. If you already
have a `.fdat` file, the [install page](install/) can write it too. Version {{VERSION}} reads data files marked FDAT only: files made for fm1-d50 0.95 (FMD5) must be made
again with the editor.

## What's new in {{VERSION}}

- The FM-1 view in a new style: the patch number in a chip, the key mode, the name large, and LED meters for the
  voices and the CPU. The D-50's LCD views keep the LCD and get the same meters.
- Messages in a band across the top, with the LCD's colour or a level bar.
- The LCD's colour can be set from the Fm1-D50 editor.
- A taller folded LCD, easier to read.
- A cleaner 32 to 44.1 kHz conversion: flat to 12 kHz, with the images above 17 kHz at -47 dB or lower.
- Its own name on the screen and over USB: Fm1-D50, by DspFreaks.

![The patch view](img/screen-patch.png "The patch view")
![The D-50's LCD, with the LED meters below](img/screen-lcd.png "The D-50's LCD view")
![A message: LCD AMBER, with the colour](img/screen-message.png "A message")

## Credits

Thanks to [mwedmark](https://github.com/mwedmark/fm1-d50) for the advances in bringing the D-50 to the FM-1, which Fm1-D50 starts
from. The sound is the PicoFaceD5 engine. The [source code](https://github.com/DspFreaks/Fm1-D50) is under GPL-3.0-only. It runs on [fm1-base](https://github.com/tidelands/fm1-base) by Charles Vestal (MPL-2.0)
and felucca-bsp, which come from Felucca by Leo Kuroshita, Hügelton Instruments. The type is Barlow Semi Condensed
(SIL Open Font License 1.1).

Roland and D-50 are trademarks of Roland Corporation. M-VAVE and FM-1 are trademarks of their owners. Fm1-D50 is not
affiliated with Roland or M-VAVE.
