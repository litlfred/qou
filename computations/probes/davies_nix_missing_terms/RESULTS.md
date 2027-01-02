# Results: the terms that belong in the Davies–Nix decay energies do not supply the missing energy

List and reasons: `PREREGISTRATION.md` (commit 8e78c97418, made before any run). Program: `missing_terms.py` (30 s). Values: `missing-terms.json`. The row "now" reproduces the published values. No published row changes.

**Answer.** Three terms must be there (A1, A2, A3). Together they move the median half-life error from 6.86 to 6.79 powers of ten. So the old wrong-sign term was not standing in for any of them, or for all of them together. Adding the four terms whose size is not derived gives 5.52 for the half-lives, but makes bindings, alpha energies and beta energies worse.

## Median errors

Bindings: 2,542. Alpha energies: 1,051, of which the heavy ones have A ≥ 150. Beta energies: 1,009. Half-lives: six, in powers of ten.

| Added | Binding % | Alpha % | Alpha, heavy % | Beta % | Half-life |
|---|---|---|---|---|---|
| nothing (now) | 0.678 | 28.73 | 27.36 | 19.85 | 6.86 |
| A1 electrons, in the comparison | 0.678 | 28.78 | 27.67 | 19.72 | 6.86 |
| A2 lowest energy over all shapes | 0.678 | 27.41 | 26.34 | 19.83 | 6.70 |
| A3 proton radius | 0.749 | 28.41 | 27.12 | 18.66 | 6.95 |
| B1 proton exchange | 1.682 | 34.03 | 31.55 | 17.99 | 6.66 |
| B2 rest of the bond sum | 0.881 | 30.66 | 28.64 | 24.61 | 6.54 |
| B3 octupole coupling | 0.676 | 29.80 | 27.80 | 19.86 | 6.72 |
| B4 vacuum polarisation | 0.643 | 27.63 | 26.55 | 20.32 | 6.91 |
| **A: all that must be there** | **0.746** | **27.34** | **26.03** | **18.79** | **6.79** |
| A and B | 0.947 | 31.60 | 30.73 | 21.69 | 5.52 |

A1 does not touch the binding column. The measured bindings also contain the electrons; that is not corrected here.

## The six emitters

Nuclear decay energy in MeV, and in brackets the error of the half-life in powers of ten.

| Emitter | Now | A | A and B | Measured energy |
|---|---|---|---|---|
| ²¹⁰Po | 2.94 (21.07) | 3.05 (19.53) | 2.25 (32.63) | 5.41 |
| ²¹²Po | 7.14 (5.39) | 7.26 (4.96) | 6.43 (8.04) | 8.95 |
| ²¹⁴Po | 6.73 (3.86) | 6.87 (3.37) | 6.01 (6.85) | 7.83 |
| ²²²Rn | 6.19 (-2.64) | 6.34 (-3.09) | 5.34 (1.80) | 5.59 |
| ²²⁶Ra | 6.47 (-8.34) | 6.62 (-8.61) | 5.66 (-4.19) | 4.87 |
| ²³⁸U | 6.05 (-11.50) | 5.72 (-9.16) | 4.91 (-4.16) | 4.27 |

The lower median of "A and B" is a shift of all six energies downwards by 0.7 to 1.2 MeV. It helps the three heavy emitters and hurts the three poloniums.

Signs expected beforehand: all came out as written (A1 and B1 lower the decay energy, A3 and B4 raise it, and A2 only raises bindings).

## Where the error is instead

The sum of the smooth terms and the constant ones (pairing, ⁴He) gives decay energies between 3.2 and 4.4 MeV for all six emitters, while the measured ones run from 4.3 to 9.0. The differences between them come mostly from the shell energy. This table compares after the fact, so it is a diagnosis and not a test.

| Emitter | Everything but the shell energy | Shell energy | Shell energy that the measurement would need |
|---|---|---|---|
| ²¹⁰Po | 3.83 | -0.89 | 1.58 |
| ²¹²Po | 3.64 | 3.50 | 5.31 |
| ²¹⁴Po | 3.33 | 3.40 | 4.50 |
| ²²²Rn | 3.21 | 2.98 | 2.38 |
| ²²⁶Ra | 3.73 | 2.74 | 1.14 |
| ²³⁸U | 4.35 | 1.97 | -0.08 |

The model's shell energy is a parabola between closed shells. Beyond the closures at 82 and 126 its contribution falls from 3.5 to 2.0 MeV; the measurement would need a fall from 5.3 to about 0. The parabola is an assumed profile. The model has the single-particle levels from which a shell energy could be computed, but the subtraction of their smooth part has a free order and width (`prop:shell-average-order-width-free`). The profile is therefore an open choice, not a derived term that was left out.

## What is not shown

- A2 keeps the chosen damping `e^(-t)`; the shapes depend on it.
- The sizes in group B are cited or chosen, not derived.
- Six half-lives are a small sample, and their median moves with one or two nuclei.
