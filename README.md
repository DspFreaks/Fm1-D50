# Fm1-D50, by DspFreaks

**English** · [Español](README.es.md)

**Turns the M-VAVE FM-1 into a Roland D-50**, the 1987 LA synthesizer. It plays the D-50's own patches, with its partials, PCM waves and
effects, from the FM-1's keys or over MIDI.

**[Install it](https://dspfreaks.github.io/Fm1-D50/)** · [Editor Lite](https://fm1-d50-lite.pages.dev) (free) · [Editor Pro](https://fm1-d50-pro.pages.dev) · [Manual](docs/MANUAL.md) · [Releases](https://github.com/DspFreaks/Fm1-D50/releases) · [Report a fault](https://github.com/DspFreaks/Fm1-D50/issues)

<img src="docs/img/screen.png" width="240" height="240" alt="Fantasia on the FM-1: the patch number, the name and the LED meters"> <img src="docs/img/card.webp" width="240" height="240" alt="Fm1-D50, linear synthesizer: the D-50's keys going off to the horizon">

## What it does

- **The sound:** 16 voices at the D-50's 32 kHz, in stereo, with its chorus, EQ and reverb.
- **Every key mode:** Whole, Dual, Split, Separate and their Solo variants, and Chase Play.
- **Up to six banks,** 384 patches. Bank 1 can be changed over SysEx and stays on the FM-1.
- **Playing:** velocity and aftertouch from the FM-1's keys; bender, modulation, portamento and hold pedal over MIDI.
- **The D-50's own LCD,** in two sizes and three colours, or a patch view with LED meters.
- **SysEx:** D-50 editors and librarians can read and send patches.

![The D-50's LCD on the FM-1](docs/img/lcd_true_green.png)

The screens, the controls and the MIDI and SysEx tables are in the [manual](docs/MANUAL.md).

## Getting started

You need an M-VAVE FM-1, a USB cable straight to the computer, and Chrome or Edge.

1. **Install the firmware** from the [install page](https://dspfreaks.github.io/Fm1-D50/install/). The FM-1 then says `No sounds yet`.
2. **Load your D-50 sounds,** made from the dumps of your own D-50's ROMs and a `.syx` bank. Either of [the two editors](#the-two-editors-lite-and-pro) writes them to the FM-1.
   The FM-1 starts with the first bank you load. After that its bank 1 is yours: what you save there stays when you turn it off, when you update the
   firmware and when you write new data.

[INSTALL.md](INSTALL.md) has the steps, how to make the data file by hand, and what to do if something goes wrong.

You install it at your own risk. The install page can put M-VAVE's firmware back.

## The two editors: Lite and Pro

<!-- editor addresses: editor-d50/set_urls.py -->
**Open them:** [Editor Lite](https://fm1-d50-lite.pages.dev) (free) · [Editor Pro](https://fm1-d50-pro.pages.dev)
<!-- /editor addresses -->

Both run in Chrome or Edge, connect to the FM-1 by USB, and start in English with Spanish as an option. **Lite is free**: it puts your sounds on
the FM-1 and plays them. **Pro is the complete editor**: it also changes the sounds, organises them and takes them on stage.

The firmware and Editor Lite are free and always will be. So is playing your own `.syx` sounds.
Only Editor Pro and the sound packs are paid, and both are optional: buy them only if you find them worth it.

| | **Lite** | **Pro** |
| --- | :---: | :---: |
| **Price** | Free | With a licence |
| Start without the ROMs, if the FM-1 already plays like a D-50 | ✅ | ✅ |
| Install it on the computer and use it without internet | ✅ | ✅ |
| One-file backup, to format or change computer | ✅ | ✅ |
| **Your sounds** | | |
| Load your own D-50's ROMs and `.syx` banks | ✅ | ✅ |
| Libraries open at once | Up to 3 | As many as you like |
| Files with several banks | Up to 3 libraries | ✅ |
| Whole folders | – | ✅ |
| Search by name | ✅ | ✅ |
| Filter by category, favourites, recently used | – | ✅ |
| Your own selections, for a song or a concert | – | ✅ |
| Find duplicates, even under another name | – | ✅ |
| Sound packs (`.synthbundle`) | – | ✅ |
| **Playing** | | |
| Click a sound and hear it on the FM-1 | ✅ | ✅ |
| On-screen and computer keyboard | ✅ | ✅ |
| Follows the FM-1's SELECT and PRESETS | ✅ | ✅ |
| MIDI keyboard connected to the computer | ✅ | ✅ |
| Bender, modulation, aftertouch and joystick on screen | ✅ | ✅ |
| Live view, full screen with large buttons | – | ✅ |
| **Editing** | | |
| Every D-50 parameter, heard as you move it | – | ✅ |
| Undo and redo, and A/B with the original | – | ✅ |
| Copy and swap tones and partials | – | ✅ |
| Save to your libraries and export `.syx` | – | ✅ |
| **The FM-1's memory** | | |
| Write the D-50 data to the FM-1 | 1 bank | Up to 6 banks |
| Replace an old bank 1, checking that every sound arrives | ✅ | ✅ |
| Read the FM-1's banks and keep them as libraries | – | ✅ |
| Save single sounds, a selection or a library to the FM-1's bank 1 | – | ✅ |
| Keep a copy of the sounds replaced in bank 1 | – | ✅ |
| Download the data as a `.fdat` file | – | ✅ |

**Pro without a licence** does what Lite does, and also opens and plays sound packs.

### Lite: load it and play

Up to three libraries of 64 sounds, the D-50's LCD at the top and a keyboard below. Click a name and the FM-1 plays it.

![Editor Lite: one library of 64 sounds, the LCD and the keyboard](docs/img/editors/lite-library.png)

It writes your ROMs' sound and one bank to the FM-1, which is all it needs to play on its own. If the FM-1 still has other sounds saved in its
bank 1, Lite says so and offers to replace them.

![Editor Lite, FM-1 tab: one bank to write](docs/img/editors/lite-fm1.png)

### Pro: what it adds

**All your libraries together.** Categories, favourites, selections and duplicates, and the chosen sound's details and actions on the right.

![Editor Pro: several libraries, categories, favourites and the actions for the chosen sound](docs/img/editors/pro-library.png)

**The patch editor.** Every parameter of the patch, its two tones and their partials. Each change sounds on the FM-1 at once; A/B compares it with
the original. Below, the keyboard with the bender, aftertouch and joystick.

![Editor Pro: the Upper tone with its envelope and LFOs, and the performance controls below](docs/img/editors/pro-editor.png)

**The FM-1's banks.** Read what is in the FM-1, save single sounds in bank 1, and choose and order up to six banks.

![Editor Pro, FM-1 tab: bank 1's 64 sounds and the data banks](docs/img/editors/pro-fm1.png)

**From your sounds to the stage.** Star the sounds you will play, press **Make the show's list**, put them in order and press **Send to bank 1…**.
Pro first keeps a copy of the sounds it replaces, checks that every one arrives and sends again any that got lost. The list is saved by itself, and
under its name it says whether the FM-1 has it just as it is or you have changed it since.

![Editor Pro: a show's list of 8 sounds, which the FM-1 has just as it is](docs/img/editors/pro-show.png)

**Live view.** The sounds in the FM-1's bank, in buttons made for a finger. The FM-1 changes as you touch, and the sound playing turns green. They
stay in the FM-1 when you turn it off, so it can also be played without the computer.

![Editor Pro, live view: 64 large buttons, Fantasia chosen](docs/img/editors/pro-live.png)

The editors are separate programs and their code is not in this repository.

## No Roland data here

The D-50's waves and patches belong to Roland. They are not in this repository, in the firmware package or on the install page: you bring your
own. A package built with the data inside is for your own use only.

## Building it

On Linux or WSL:

```bash
tools/dspfreaks/build.sh
```

The firmware package and the install page come out in `dist/`. The [releases](https://github.com/DspFreaks/Fm1-D50/releases) are built the same way by GitHub, from this code,
in [release.yml](.github/workflows/release.yml). How the firmware is laid out is in [FM1-BASE.md](FM1-BASE.md).

| Folder | What it holds |
| --- | --- |
| `fm1base/` | The app: the panel, the screen, MIDI, and its settings in `fm1.toml` |
| `d50/` | The glue between the app and the engine, and the 32 to 44.1 kHz filter |
| `third_party/picofaced5/` | The D-50 engine |
| `site/` | The install page's text, pictures and theme |
| `tools/` | The build, the data packer (`d50_pack.js`) and the engine's tests |
| `rescue_tools/` | Puts M-VAVE's firmware back on an FM-1 that does not start |

What is known about the D-50, with sources: [RESEARCH.md](RESEARCH.md) and [docs/D50-FIRMWARE.md](docs/D50-FIRMWARE.md).
Found a fault? Open an [issue](https://github.com/DspFreaks/Fm1-D50/issues).

## Licence

As a whole the firmware is **GPL-3.0-only**: most files are GPL-3.0-or-later, but `d50/resample_table.inc` is GPL-3.0-only ([LICENSE](LICENSE)).
The engine, [PicoFaceD5](https://github.com/Michi71/PicoVintageSynthCollection), is GPL-3.0, used with its author's
[agreement](https://github.com/Michi71/PicoVintageSynthCollection/issues/194). The platform,
[fm1-base](https://github.com/tidelands/fm1-base) with felucca-bsp, is MPL-2.0. No closed library is linked: Bluetooth, which would need
JieLi's, is off. Origin and changes: [NOTICE](NOTICE).

Roland and D-50 are trademarks of Roland Corporation. M-VAVE and FM-1 are trademarks of their owners. Fm1-D50 is not affiliated with either.

## Thanks

To [mwedmark](https://github.com/mwedmark) for the advances in bringing the D-50 to the FM-1: this firmware is a modified version of the project, [fm1-d50](https://github.com/mwedmark/fm1-d50).

To Michi71 for the PicoFaceD5 engine, and to Charles Vestal and Leo Kuroshita for the platform.

I also thank Mauricio Diaz for being the legend and inspiration on the D50 https://www.youtube.com/watch?v=80Mkj6xEb_k
