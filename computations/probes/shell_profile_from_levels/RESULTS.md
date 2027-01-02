# Results: the shell energy between closures from the levels

Plan: `PREREGISTRATION.md` (commit 4e5c9b2c24, before any run). Program: `shell_profile.py` (27 s). Values: `shell-profile.json`. Lean: `QOU/Nuclear/ClosureCurveShellProfile.lean`, no `sorry`. The row "now" reproduces the published values. No published row changes.

**Answer.** The level sum has one polynomial curve through its closures, so the shell energy between closures follows from the levels with no smoothing order and no width. It is not a parabola. In its place the median half-life error falls from 6.86 to 2.52 powers of ten. The binding and beta errors rise, and the alpha energies hardly change. The levels themselves, and the premise that a closed shell has no shell energy, are still assumed.

## Median errors

P: table values at the closures, profile from the levels. Q: the level result alone. "+ A" adds the three required terms of `../davies_nix_missing_terms/`. Half-lives in powers of ten.

| | Binding % | Alpha % | Alpha, heavy % | Beta % | Half-life |
|---|---|---|---|---|---|
| now (parabola) | 0.678 | 28.73 | 27.36 | 19.85 | 6.86 |
| **P** | **0.842** | **28.35** | **26.60** | **25.29** | **2.52** |
| Q | 0.912 | 27.23 | 25.34 | 22.91 | 1.48 |
| now + A | 0.746 | 27.34 | 26.03 | 18.79 | 6.79 |
| P + A | 0.955 | 27.46 | 25.09 | 22.06 | 2.32 |
| Q + A | 1.183 | 26.26 | 24.22 | 19.70 | 3.51 |

Nothing was chosen from this table. P was named the answer to the question before the run.

## The six emitters

Nuclear decay energy in MeV, and in brackets the error of the half-life in powers of ten.

| Emitter | Now | P | Q | Measured energy |
|---|---|---|---|---|
| ²¹⁰Po | 2.94 (21.07) | 4.73 (4.06) | 4.98 (2.49) | 5.41 |
| ²¹²Po | 7.14 (5.39) | 9.12 (-0.23) | 9.11 (-0.21) | 8.95 |
| ²¹⁴Po | 6.73 (3.86) | 8.23 (-0.98) | 7.73 (0.47) | 7.83 |
| ²²²Rn | 6.19 (-2.64) | 5.72 (-0.43) | 3.75 (13.26) | 5.59 |
| ²²⁶Ra | 6.47 (-8.34) | 7.47 (-12.09) | 4.53 (2.50) | 4.87 |
| ²³⁸U | 6.05 (-11.50) | 5.15 (-6.47) | 4.23 (0.35) | 4.27 |

P brings the three poloniums and radon close, makes radium worse and leaves uranium far off. Six half-lives are a small sample.

## The profile itself

Lowest value of the shell energy in each band, in units of ħω, and the values at mid-band.

| Band | Lowest | Middle, exact curve | Middle, Gaussian smoothing, widths 1.0 to 1.5 | Middle, parabola of the table |
|---|---|---|---|---|
| 28–50 | -0.58 | -0.28 | -0.28 to -0.30 | -0.58 |
| 50–82 | -1.68 | -1.58 | -1.52 to -1.54 | -1.08 |
| 82–126 | -2.71 | -2.71 | -2.55 to -2.60 | -1.81 |
| 126–184 | -1.99 | -1.60 | -1.39 to -1.40 | -2.81 |

- The smoothed values are a check and enter no arm. They differ from the exact curve by 7 % or less up to 126, and by 16 % at most above 126. So the premise about closed shells matters little for the profile.
- The parabola is too shallow between 50 and 126 and too deep between 126 and 184. Five of the six emitters have their neutrons in that last band.

## Expectations against outcomes

| Expected | Found |
|---|---|
| `S ≤ 0` everywhere above 28 | **No.** It reaches +0.20 ħω between 126 and 184, where the levels have a weak closure of their own |
| Agreement with the smoothed depth within 30 % on 50–82 and 82–126 | Yes |

## Departures from the plan

- The plan said the curve passes through the closure at 258. The levels do not close there: the order of levels behind `closure_energy` breaks above 184. The Lean statement is about the named set of levels and stays true. No nucleus of the table lies above 184, so no number depends on it.
- Between 20 and 28 the other curve changes the binding error from 0.8421 to 0.8419 % and no half-life.

## What is still assumed

1. The levels: the oscillator, its two strengths and its energy unit (named choice N43). The parabola did not use them, so a switch would bring that choice into the Davies–Nix rows.
2. A closed shell has no shell energy in the level sum.
3. In arm P, the values at the closures, as now.
4. The damping of the shell energy with deformation, as now.
5. That the shell energy is not already inside the bond energies, which contain the motion of the nucleons. This applies to the present table too.
