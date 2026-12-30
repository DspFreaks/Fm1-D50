# Fm1-D50 manual

The screens, the FM-1's keys and knobs, MIDI and SysEx. To install it, see [INSTALL.md](../INSTALL.md).

- [The screen](#the-screen)
- [The panel](#the-panel)
- [MIDI](#midi)
- [SysEx](#sysex)

## The screen

At power-on a white screen shows the name and the firmware's version. Then the screen shows the D-50's power-on message for two seconds, always in the LCD at true size and whatever view is chosen:
`Fm1-D50`, with the firmware's version under it (`v1.4`). Then the chosen view follows.

HOME steps through three views:

1. **The FM-1 screen**, with the patch's number, key mode and name, and LED meters for the voices and the CPU.
2. **The LCD at true size:** 2 lines of 40 characters, one pixel a dot. K3 sets the dot height.
3. **The LCD folded:** each line split in two at column 24, at a size that is easy to read.

![The folded view](img/lcd_folded_green.png)

Hold HOME for 3 seconds to step through the LCD's colours:
- **Green:** an ordinary LCD.
- **Amber** and **blue:** the backlights of real D-50s.

![Amber](img/lcd_folded_amber.png)
![Blue](img/lcd_folded_blue.png)

The view and the colour are saved with SAVE.

## The panel

| Control | What it does |
| --- | --- |
| Keys | Play; F3 to G5, with velocity and aftertouch |
| OCT − / OCT + | Octave, −2 to +2 |
| SELECT / PRESET encoders | The patch, through all banks: 1-11 to 6-88 |
| ARP | The D-50's CHASE button: Chase Play on or off |
| HOME | The view; held 3 s, the LCD's colour |
| K1 | The joystick's X, as on a D-50: the selected tone's partial balance, partial 1 against partial 2 |
| K2 | The joystick's Y, as on a D-50: the tone balance, the Upper against the Lower tone (the LCD's Bal) |
| K3 | The LCD's dot height (true-size view) |
| K4 | The selected tone for K1 and for the EQ and Chorus pages, as the D-50's UPPER and LOWER keys: right the Lower, left the Upper (the Upper at start) |
| SEL | The D-50's TUNE/FUNCTION page, and back: K1 Master Tune (427.5 to 452.6 Hz in 100 steps, 440.0 at first), K2 Key Transpose (−12 to +12): the FM-1's keys only, as on a D-50; notes from MIDI are not moved. Both kept with SAVE, as the D-50 keeps them over a power cycle; a Master Tune from MIDI (RPN 1) is not kept, as on a D-50 |
| EDIT | The edit pages in turn (Output Mode, Chase, EQ, Chorus, MIDI Channel: BasicCH, Omni, Control, Local; Data Transfer, below; FM-1 Setup, below), then the play screen |
| SAVE | Saves the patch, bank, octave, view, colour, the MIDI settings, Master Tune and Key Transpose and the FM-1 Setup page; and bank 1, when SysEx changed it and it is not yet saved (below). Held 2 s: WRITE (below) |

The joystick's balances are edits of the current patch, as the edit pages' are: they last until another patch is chosen. On an edit page (EDIT), K1 to K4 are that page's parameters instead.

**EQ** and **Chorus** edit the selected tone (K4 on the play screen; the page's top line says Upper or Lower), with the D-50 firmware's own pages:
EQ `Lf Lg Hf HQ Hg` (the low frequency 63 to 840 Hz, its gain −12 to +12, the high frequency 250 Hz to 9.5 kHz, its Q 0.3 to 6.0 and gain), and
Chorus `Type Rate Dpth Bal` (type 1 to 8, the others 0 to 100). EQ has five values for four knobs: K1 moves the cursor (a line under the value),
K2 changes the value above it. Chorus is K1 to K4, left to right. WRITE keeps them with the patch.

## MIDI

It receives and sends over USB. The **MIDI Channel** page (EDIT) has the D-50's settings, kept with SAVE:

- **BasicCH** (K1), 1 to 16, default 1: the channel it plays on with omni off, and its SysEx device ID, as on a D-50 (the device ID is the
  basic channel less one: channel 1 is `00`).
- **Omni** (K2), default ON: ON plays every channel, as before; OFF only the basic channel.
- **Control** (K3), the D-50's MIDI-1 setting, default B.CH: the channel the program change, aftertouch and controllers come on in the
  mono mode (below). B.CH is the basic channel and G.CH the global channel, the one below it. MdeOff ignores Mono and Poly, and choosing it
  ends the mono mode.
- **Local** (K4), default ON, as on a D-50: OFF lets the FM-1's keys only be sent (below), not sound, to play another instrument or a DAW.
  Their aftertouch is only sent too. The encoders then send a program change without changing the patch (the screen says PROG OUT); MIDI
  in plays as ever. CC 122 on the basic channel sets it (0 off, 127 on). Turning it off ends the notes the keys sound.

**What it sends**, as a D-50 does, on the patch's **TxCH** (a patch setting: B, the basic channel, or 1 to 16):

- **The keys:** note-on with velocity and note-off (as velocity 0), moved by Key Transpose. When the last key is released, CC 123 All Notes Off.
- **Aftertouch**, from how hard a held key is pressed.
- **A program change** (0 to 63, in the bank) when a patch is chosen with the encoders, but not when MIDI chose it.
- **When TxCH changes** with a new patch: the held keys' note-offs and All Notes Off on the old channel, then CC 124 Omni Off and CC 127 Poly on the new one.

The joystick (K1, K2) is not sent, as a D-50's is not. The FM-1 has no bender, lever or pedals of its own to send.

**The mono mode** (CC 126 on the basic channel, with omni off), as on a D-50: the value is the number of channels, from the basic channel
up (0 and 9 to 16 give 8, and no further than channel 16). Each channel is a monophonic part of its own, with its own bender, whatever the
patch's key mode is: a new note on a channel ends that channel's last one. It is for a MIDI guitar, a channel a string, or a sequencer
part a channel. With omni on, Mono plays polyphonically. **CC 127 (Poly)** ends it; from then on, the Solo key modes (Whole-S, Dual-S,
Split-US and so on) play polyphonically too, as on a D-50, until Mono or MdeOff. Each turns the notes off. The mode is not kept over a
power cycle (a D-50's is not either); the screen says MONO or POLY.

**The Separate key modes** (SEP and SEP-S), as on a D-50: the FM-1's keys and the basic channel play the patch's Lower tone,
polyphonically. The patch's own SepCH (a patch setting, OFF or 1 to 16) plays the Upper: polyphonically in SEP, one note at a time in SEP-S. Each
tone has its own bender, modulation, aftertouch, portamento and hold pedal. SepCH takes notes, the bender, aftertouch and CC 1, 5, 6, 64, 65,
98 to 101 and 123, but no volume and no program change. As on a D-50, a message on SepCH also goes through the basic channel's test, so with
omni on (or SepCH the basic channel) it plays both tones. With SepCH OFF only the Lower sounds. None of the six banks has such a patch;
a librarian can make one.

| Message | What it does |
| --- | --- |
| Note on and off | Play, with velocity |
| Program change | The patch, 0 to 63, in the bank CC0 chose |
| CC0 | The bank for the next program change, 0 to 5 |
| Pitch bend | The bender, over the patch's range or RPN 0's |
| Channel pressure | Aftertouch |
| CC1 | Modulation |
| CC5, CC65 | Portamento time and switch |
| CC7 | Volume |
| CC64 | Hold pedal |
| CC80 | Chase Play on (64 and up) or off |
| CC81 | The joystick's tone balance (K2, Y): 0 to 127 over 0 to 100, the Upper against the Lower tone. Ours: the D-50 has no controller for it |
| CC82 | The joystick's partial balance (K1, X): 0 to 127 over 0 to 100, of the selected tone (K4). Ours |
| CC100, CC101, CC6, CC38 | RPN 0: the bender range (up to 12). RPN 1, Fine Tuning: Master Tune, as on a D-50, once both data entry bytes have come (the centre is 440.0 Hz, about ±50 cents over half the range; the TUNE/FUNCTION page shows it) |
| CC98, CC99 | An NRPN: the data entries after it are not taken, until the next RPN |
| CC120, CC123 | All sound off, all notes off |
| CC122 | Local, as on a D-50: 0 off, 127 on, on the basic channel (above) |
| Active Sensing (FE) | As on a D-50: after an FE, about 0.7 s with no MIDI at all ends the notes and sets the bender, lever, aftertouch, volume, pedal and RPN back to rest (the screen says SENSING LOST), until the next FE |
| CC124, CC125 | Omni off, omni on, as on a D-50: only on the basic channel and with the value 0. They set the MIDI Channel page's Omni (kept with SAVE) and turn the notes off |
| CC126, CC127 | Mono (the value: the channels) and Poly (value 0), as on a D-50: only on the basic channel, not with Control MdeOff (above) |
| SysEx DT1, RQ1 | Roland, model 14h: the temporary area at 00 00 00 and the internal memory at 02 00 00 (below) |

## SysEx

**The D-50's own** (`F0 41 dev 14 ...`, Roland, model 14h), both ways the D-50's Data Transfer menu has: one-way ("Bulk Dump.O",
"Bulk Load.O") and with the handshake ("Bulk Dump", "Bulk Load").

One-way:

| Message | What it does |
| --- | --- |
| DT1 (`12`) | Writes data at an address; the checksum is checked. |
| RQ1 (`11`) | Reads data from an address; the FM-1 answers with DT1s of up to 256 bytes, one at a time as the computer reads. |

With the handshake (Roland's protocol of the time; not yet tried against a real D-50 or a librarian):

| Message | What the FM-1 does |
| --- | --- |
| WSD (`40`, address, size) | Answers ACK: the computer may send. |
| DAT (`42`, address, data) | Writes the data as a DT1 does and answers ACK; ERR when the checksum is wrong (the computer sends it again). |
| EOD (`45`) | Answers ACK: the transfer is done. |
| RQD (`41`, address, size) | Sends the data as DATs of up to 256 bytes, each after the computer's ACK of the one before, then EOD; RJC when nothing is at that address. |
| ACK (`43`), ERR (`4E`), RJC (`4F`) | From the computer: the next DAT, the last one again, or stop. |

Without D-50 data on the FM-1, WSD and RQD are answered with RJC.

| Address | What it is |
| --- | --- |
| `00 00 00` | The temporary area: the current patch's 448 bytes (upper partial 1 and 2, common, lower partial 1 and 2, common, patch; 64 bytes each). A DT1 or DAT here changes the sound at once. A byte above its parameter's maximum is skipped, as on a D-50 (the rest of the message is written). |
| `02 00 00` | The internal memory: the bank chosen, 448 bytes a patch (64 patches, up to `03 60 00`). Bank 1 (the screen's I) is the D-50's internal memory and is kept in the flash (below); on another bank (a card, C) what is written lasts until another bank is chosen. |
| `03 60 00` | The reverb data of a bulk dump, to `04 0E 7F` (a nibble a byte: the D-50's reverb types 17 to 32 for its reverb chip). Kept as the D-50 keeps it and sent back, after the patches when the whole memory is asked for (`02 00 00`, size `02 0F 00`), so a librarian's dump read back from the FM-1 is whole. The FM-1's reverb is a model and does not use it. On bank 1 kept in the flash with the patches; on a card until another bank is chosen. |
| Anything else | Taken and ignored. The D-50 has no other area in SysEx: no system area, since its MIDI and function settings are not reachable by SysEx. |

The FM-1 takes and answers only the D-50 messages for its own device ID (the basic channel less one, the MIDI Channel page); it answers
with that ID. A faulty message shows its error on the screen (wrong format, checksum or address).

Where the FM-1 differs from a D-50 ([D50-FIRMWARE.md](D50-FIRMWARE.md)):

- It takes more: the internal memory and the handshake at any time, both ways, where a D-50 takes them only on its Data Transfer screen in
  the direction chosen there, and never answers an RQ1 there. It also takes more than 256 data bytes in one message.
- It is stricter on a wrong checksum: nothing is written, where a D-50 has already written the data.
- It has no Exclu switch (all SysEx is always taken) and no memory protect.
- It has no card memory in SysEx: the D-50's card items of the Data Transfer menu have no counterpart, and the FM-1's other banks (C) are not reachable by address. `02 00 00` is the bank that is chosen.
- It starts a dump itself from the Data Transfer page (below), as the D-50 does from its menu; a computer may also ask for one (RQ1, RQD) at any time.

**Data Transfer** (the EDIT page after MIDI Channel), the D-50's own menu for a librarian that waits for the synth to begin, as D50 Librarian's download does. K1 chooses the item, SAVE starts it (as the D-50's Enter; on this page SAVE does not save the settings), and leaving the page (EDIT, SEL) ends a transfer under way. The items are the D-50's, of the whole internal memory (`02 00 00`: the bank in RAM, with the reverb data once a dump brought them):

| Item | What the FM-1 sends |
| --- | --- |
| Bulk Dump | WSD, then a DAT of 256 bytes on each of the computer's ACKs, then EOD. Start the librarian's receive first, then this. |
| Bulk Load | RQD; the computer answers with its WSD and DATs (any time, they are taken as ever). |
| Bulk Dump.O | DT1s of 256 bytes one-way, the whole memory. Start the librarian's receive first. |
| Bulk Load.O | Nothing: DT1s are taken as ever. |

Bulk Dump and Bulk Dump.O always send the D-50's own size (`02 0F 00`); with no reverb data in the FM-1 (none was ever loaded by a dump) that part goes out as zeros, so a librarian that expects the whole memory takes it. The screen says Complete . when it is done, and Error Reject when the computer gave up (RJC) or asked for something else. Tried with D50 Librarian (one-way only: Bulk Dump.O and Bulk Load.O, issue #51); not against a real D-50. The card items of the D-50's menu have no counterpart.

**Bank 1 is kept**, as a D-50 keeps its internal memory: what SysEx writes into it (the patches at `02 00 00` and the reverb data) is saved
in the flash and is there after a power cycle, an update and new D-50 data. Until the first save it is the factory bank of your data file.
The other banks are cards: what is written into one lasts until another bank is chosen.

- **Store Auto** (the default): it is saved by itself once SysEx has been quiet for 1.5 seconds after its last write into bank 1 (and no
  Data Transfer is under way), so a whole dump is saved once. The screen says SAVING, then SAVED and Complete . on the LCD.
- **Store SAVE**: it is saved only when you press SAVE (the SAVE key lights while there is something to save). Choosing another bank first
  loses what was not saved.

A save takes about a second; held notes end when it starts. It writes the flash in two copies, each time the older one, so a save cut short
(the power, a new SysEx write) leaves the one before.

**FM-1 Setup** (the EDIT page after Data Transfer): the FM-1's own settings, which a D-50 has not; kept with SAVE. K1 is **Store**, Auto or
SAVE (above). K2 is **Voices**, the polyphony cap: each tone's voices at most, 1 to 16 (16 at start, the D-50's own: 16 notes in Whole, 8 a
tone in the other key modes). It holds over a program change; voices over a lower cap sound on to their release. The CPU guard, which takes a
voice away when the load is too high, never goes above it. K3 is **VCrv**, the velocity curve of the FM-1's keys, -5 to +5 (0 at start, as
measured): + makes a hard strike needed for the top velocities, - reaches them with less. It acts on the 20 sensed keys (F3 to C5); the
top row's keys and MIDI in keep their velocity.

**WRITE**, as the D-50's: **SAVE held 2 seconds** writes the current patch, with its edits (the edit pages', the joystick's, SysEx into the
temporary area `00 00 00`), into its own place in bank 1 (I-11 .. I-88), and bank 1 is saved in the flash at once, whatever Store is. The
screen says WRITE I-xy, SAVING, then SAVED, and the LCD Complete . A short press of SAVE saves the settings as before, on its release. Bank 1
only: on a card the screen says ONLY TO BANK I (the cards are read-only).

**For measuring** (`F0 7D 'S' 'F' 02 ... F7`, six bytes):

| Command | What it does |
| --- | --- |
| `0B` | Reads the load: where the time goes, the CPU load and its peak, the voices, the cores and the missed audio blocks. |
| `0C bits` | Leaves out the reverb (1), the chorus (2) or the EQ (4), to see what each costs. |
| `0D c` | Reads what SysEx came in: the frames that reached the D-50 and their DT1s, the F0s, F7s and bytes the USB interrupt saw, and which of the internal memory's 136 places of 256 bytes a DT1 began at, both as the app got them and as the interrupt saw them (issue #84). `c` 1 starts the counts again. |
| `0F s` | Fm1-D50: sets the LCD's colour (0 green, 1 amber, 2 blue), as HOME held does; the editor sends it when its LCD is clicked. Kept on SAVE. |
| `0E 00` | Reads the last 32 DT1s that reached the D-50, oldest first: each one's address, number of data bytes and first data byte (issue #51: what a librarian or an editor sends). |

**From the platform** ([fm1-base](https://github.com/tidelands/fm1-base)): the update of the firmware and of the D-50 data, backup and restore, and the companion's services. The
install page and fm1-base's tools use them; music software does not need them.
