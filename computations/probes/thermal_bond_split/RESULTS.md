# Results: temperature-weighted bond placements (bean qou-6ldx)

Preregistered in `PREREGISTRATION.md` (commit 0dbea6048e, before `probe.py`). Exact
polynomials; occupations are exact Fractions in `results.json`. The decimals below are
rounded for display only.

Each placement is weighted x^(bonds): x = 1 is hottest (all placements equal), and
x → ∞ is the PR 20743 mixture of 3-factors. Spread is the largest gap, over all
nucleons, between the most- and least-used of one nucleon's bonds. An even split is
spread 0.

## Spread

| x | 1 | 2 | 4 | 16 | 256 | ∞ |
|---|---:|---:|---:|---:|---:|---:|
| ⁸Be | 0.106 | 0.207 | 0.321 | 0.531 | 0.784 | 0.833 |
| ¹²C | 0.161 | 0.249 | 0.325 | 0.427 | 0.517 | 0.534 |
| ¹⁶O | 0.118 | 0.176 | 0.222 | 0.280 | 0.327 | 0.336 |

## ¹⁶O occupation by the degrees of the bond's two ends

| x | 1 | 2 | 4 | 16 | 256 | ∞ |
|---|---:|---:|---:|---:|---:|---:|
| surface 5–5 | 0.415 | 0.509 | 0.579 | 0.660 | 0.722 | 0.734 |
| 5–9 | 0.297 | 0.334 | 0.357 | 0.380 | 0.396 | 0.399 |
| interior 9–9 | 0.200 | 0.200 | 0.199 | 0.199 | 0.201 | 0.202 |

The interior 9–9 bonds stay at about 0.20 at every temperature. The even share for a
degree-9 nucleon is 3/9 = 1/3. Cooling only moves weight onto the surface.

## Predictions
- **T1** (no tested x gives an even split in ¹²C or ¹⁶O): passes. The spread is positive
  at every x, and in ⁸Be too.
- **T2** (the spread grows with x): passes in all three nuclei at the tested points.
- **T3** (surface bonds most used at every x): passes in ¹²C (4–4) and ¹⁶O (5–5). In ⁸Be
  it passes only if "surface" means the 4–4 bonds: at x ≤ 16 these beat the 3–5 bonds.
  At x = 256 and x → ∞ the 3–5 bonds are on top.

## What this means
A temperature mixture does not give the even split. It is least uneven at x = 1, the
hottest point, and never reaches zero there. Within this reading, the even split of a
nucleon's total among its bonds (production's 3/geomean cap) is not a thermal average
of placements, at any temperature. It stays a separate premise.

Scope (a): equal bond energies, production cluster, A ≤ 16, five sampled x values (the
spread was not shown monotone between them). Nothing wired.
