# How the firmware is built

Fm1-D50 is an app on [fm1-base](https://github.com/tidelands/fm1-base) (MPL-2.0, on felucca-bsp). `fm1base/fm1.toml` holds its
settings, with the reason for each.

## Building

On Linux or WSL, `tools/dspfreaks/build.sh` does everything: it fetches the platform and JieLi's toolchain, builds the package without
Roland data, and makes the install page. It leaves both in `dist/`.

By hand, with the toolchain already in fm1-base's `.toolchain/`:

```bash
bash tools/ci/fetch_platform.sh ../fm1-base
python3 tools/ci/make_pcm_table.py roms/gen
cd ../fm1-base && JIELI_DOCKER=0 python3 tools/build.py ../Fm1-D50/fm1base --no-ble
```

The platform is a fork of fm1-base at a fixed commit, and felucca-bsp with `tools/ci/felucca-bsp-d50-layout.patch`: the D-50's samples need one
block of flash that the usual layout does not have.

## The flash

| Addresses | What is there |
| --- | --- |
| `0x04000` to `0x4DFFF` | The firmware |
| `0x4E000` to `0xDDFFF` | The D-50 data: the samples and up to six banks, 589 792 bytes at most |
| `0xDE000` to `0xDFFFF` | The panel's calibration |
| `0xFC000` on | The settings |

The data is fm1-base's resource region (`plat_res`). The firmware uses it only if its length and CRC-32 are right and it is marked `FDAT`, so
an interrupted install shows a message and never plays noise. Updating the firmware keeps it. Another fm1-base firmware uses the same area and
overwrites it.

The firmware takes both flash chips the FM-1 is sold with, by their identity: the Puya P25Q80 (`856014`) and the UC25HQ80 of the units sold since
autumn 2026 (`B36014`). With any other it writes nothing.

## The processor

- It runs at **396 MHz**. After two failed starts it falls back to 360 MHz.
- **Two cores:** the voices are shared between them, and the first one adds the chorus, EQ and reverb.
- **The audio code runs from RAM,** because reading it from flash competes with the samples. RAM code may call only RAM code, and the build
  checks it (`d5_hot.h`, `ram_code_allow`).
- **The CPU guard** (`d50_guard`) acts before an audio block is lost. Over 80 % it fades the oldest released voice; over 87 %, or after a lost
  block, it fades the voice held longest and lowers the voice limit. Under 60 % the limit goes up again.

Measured on an FM-1 at 396 MHz in November 2026, before Fm1-D50's own changes: all 64 factory patches held their 16 voices with no block
lost. The heaviest, Spacious Sweep, took 88 % (90 % in its release); Fantasia, 58 %. The load can be read over SysEx (command `0B` in the
[manual](docs/MANUAL.md#sysex)).

## If the FM-1 does not start

After two failed starts with no way to update, it enters `UBOOT`. `rescue_tools/fm1_rescue.py` puts M-VAVE's firmware back over USB, from
macOS or Linux; the steps are at the top of that file. Someone has to be at the FM-1.
