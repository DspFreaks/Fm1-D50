# Installing the D-50 on an FM-1

You install the firmware from the install page, and write the D-50's data, made from your own D-50, to the FM-1. The simplest way is the
Fm1-D50 editor ([Lite](https://fm1-d50-lite.pages.dev), free, or [Pro](https://fm1-d50-pro.pages.dev)): load your ROM dumps and a bank in it and write them from its FM-1 tab, without making a file. This guide makes the file by hand.

> **BYOR: Bring Your Own ROM. The D-50's sound is Roland's.** Its PCM wave ROM and its patch banks are not in this repository, not on the install page and not in any
> release, and never will be. You make the data from your own D-50 (the ROM dumps and the SysEx bank dumps you read out of it), on your own
> computer. The install page reads your file in your browser and writes it to your FM-1; nothing is uploaded.

## Step 1: make your data file

You need:

- Your D-50's **PCM ROMs and program EPROM**, dumped, and **one or more bank dumps** (`.syx`, a D-50 bulk dump of 64 patches each; up to six).
  [third_party/picofaced5/tools/d5_extract/README.md](third_party/picofaced5/tools/d5_extract/README.md) lists the chips and their CRC-32s.
- Python 3 and Node.js, and a checkout of this repository (`git clone https://github.com/DspFreaks/Fm1-D50`).

From the root of the checkout:

```bash
python3 third_party/picofaced5/tools/d5_extract/d5_make_blob.py YOUR_ROM_DIR roms/gen
node tools/d50_pack.js roms/gen/d5_pcm.bin roms/out/d50_fm1base.fdat --bank bank1.syx --bank bank2.syx
```

The first command writes `roms/gen/d5_pcm.bin` (the 512 KB of samples). The second packs them with your banks into `roms/out/d50_fm1base.fdat`:
**that is your data file.** Both folders are ignored by git; keep it so, and never share the file.

## Step 2: put it on your FM-1

You need an M-VAVE FM-1, a USB cable straight to the computer (no hub), and Chrome or Edge.

1. Open the [install page](https://dspfreaks.github.io/Fm1-D50/install/). (`tools/dspfreaks/build.sh` also makes it, in `dist/page/`.)
2. Under **Your D-50 data**, press **Choose your file** and pick your `d50_fm1base.fdat`. The page checks that it is D-50
   data and says how big it is.
3. Connect the FM-1 and press **Install**. The browser asks once to allow MIDI: allow it. **Do not unplug the cable while it writes.**
   The page writes the firmware, the FM-1 restarts as **Fm1-D50**, and the page then writes your data (the screen says `RESOURCES`).
4. The FM-1 restarts once more, and shows the play screen with patch 1-11. The keys play.

Good to know:

- **Only the data, or only the firmware.** If the firmware is already there, choose your file and press **Write only the data**; the FM-1 then
  restarts by itself to start on it. To update the firmware alone, install without choosing a file: the data that is in the FM-1 is kept.
- **New data over old.** Writing a different file replaces the data; writing the same file again does nothing.
- **Bank 1 stays as you saved it.** It is the D-50's internal memory: once something has been saved in it, it stays when you write new data, and the
  FM-1 goes on starting with it. To start with the new data's first bank, write the data with the Fm1-D50 editor: it notices and offers to replace
  bank 1. The install page does not.
- **Back to M-VAVE's firmware:** the page has "Back to the stock firmware" at the bottom (you download M-VAVE's `FM-1.fwsc` yourself).

## If something goes wrong

| What you see | What it means |
| --- | --- |
| `No sounds yet` on the screen | The firmware is there, the data is not. Write it from the FM-1 tab of the Fm1-D50 editor; or, with a `.fdat` file, choose it on the install page and press **Write only the data**. |
| New data written, and the old sounds are still in bank 1 | They were saved there before. Connect the Fm1-D50 editor, write the data from it and accept replacing bank 1. |
| `Wrong data file` on the screen | The data is there, but this firmware cannot use it (made for another version, or with no bank). Write it again with the Fm1-D50 editor. |
| The page says "That file is not D-50 data" | It is not the `.fdat` that `tools/d50_pack.js` makes. Check step 1. |
| The page says the file is too big | The region holds 589 792 bytes; your file is larger than that. Use fewer banks. |
| The install page does not find the FM-1 | Use Chrome or Edge, allow MIDI, connect the cable straight to the computer, and close other programs that hold the MIDI port (a DAW, M-UPGRADE). |
| "the FM-1 is playing" | Stop the sound (release the keys, stop the MIDI source), then write again. |
| The FM-1 does not start (twice, then `UBOOT`) | `fm1_rescue` puts M-VAVE's firmware back: see [FM1-BASE.md](FM1-BASE.md#if-the-fm-1-does-not-start). |
| The sound drops out | The firmware runs the FM-1 at 396 MHz; after two failed starts it falls back to 360 MHz. Try again, and tell us the patch: <https://github.com/DspFreaks/Fm1-D50/issues>. |

Installing another fm1-base firmware afterwards uses the same flash area and **overwrites the D-50's data**: write it again from the page.

## Building the firmware yourself

Not needed for the above. If you want to build the firmware (it takes JieLi's toolchain, which runs natively on Linux, in WSL, or in Docker on
macOS), run `tools/dspfreaks/build.sh`, or follow the steps in [FM1-BASE.md](FM1-BASE.md) by hand. Built by hand with your data file at `roms/out/d50_fm1base.fdat`, the package carries it too, which makes
it **for your own use only: never share it or put it on the web.** Install it with `tools/fm1_install.py` (and
`tools/fm1_resources.py` for the data) from fm1-base.
