// Writes the 32 kHz -> 44.1 kHz resampling filter the firmware uses (d50/resample_table.inc, fm1base/app.c): a 32-tap
// Kaiser-windowed sinc (cutoff 0.46 of the input rate, beta 9) at 256 phases, Q14, each phase summing to exactly 16384.
// Response: flat to 12 kHz (0.0 dB), -0.3 dB at 13 kHz, -2.2 dB at 14 kHz; images above 17 kHz at -47 dB or lower.
// (Fm1-D50: was 12 taps, cutoff 0.45, beta 6: -1.1 dB at 12 kHz, -4.8 dB at 14 kHz, images above 16 kHz at -13 dB.)
//   node tools/make_resampler.js
const fs = require('fs'), path = require('path');
const TAPS = 32, PHASES = 256, CUT = 0.46, BETA = 9;
function bessel0(x) { let s = 1, t = 1; for (let k = 1; k < 30; k++) { t *= (x / 2 / k) ** 2; s += t; } return s; }
const rows = [];
for (let p = 0; p < PHASES; p++) {
  const f = p / PHASES, row = [];
  for (let k = 0; k < TAPS; k++) {
    const x = k - (TAPS / 2 - 1) - f;                    // tap k sits at input sample floor(position) - 5 + k
    const w = Math.abs(x) < TAPS / 2 ? bessel0(BETA * Math.sqrt(1 - (x / (TAPS / 2)) ** 2)) / bessel0(BETA) : 0;
    row.push(2 * CUT * (x === 0 ? 1 : Math.sin(2 * Math.PI * CUT * x) / (2 * Math.PI * CUT * x)) * w);
  }
  const sum = row.reduce((a, v) => a + v, 0), q = row.map(v => Math.round(v / sum * 16384));
  q[TAPS / 2 - 1 + (f >= 0.5 ? 1 : 0)] += 16384 - q.reduce((a, v) => a + v, 0);   // the largest tap takes the rounding
  rows.push('{' + q.join(',') + '},');
}
const out = path.join(__dirname, '../d50/resample_table.inc');
fs.writeFileSync(out, `/* SPDX-License-Identifier: GPL-3.0-only WITH GPL-3.0-linking-exception */
/* Written by tools/make_resampler.js: ${TAPS}-tap Kaiser-windowed sinc (cutoff ${CUT} of the input rate,
 * beta ${BETA}) at ${PHASES} phases, Q14; each row sums to 16384. Row p is for a position p/${PHASES} past input sample n, tap k
 * multiplies sample n - ${TAPS / 2 - 1} + k. */
#define RESAMPLE_TAPS ${TAPS}
#define RESAMPLE_PHASES ${PHASES}
static int16_t resample_table[RESAMPLE_PHASES][RESAMPLE_TAPS] = {
${rows.join('\n')}
};
`);
console.log('wrote', out);
