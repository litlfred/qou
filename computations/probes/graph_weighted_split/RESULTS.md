# Results: bond split under the graph's own weights and q-strand counting (bean qou-6ldx)

Preregistered in `PREREGISTRATION.md` (commit 54f86d5675, before `probe.py`). The sums
are exact Fractions over production's edge weights, which are read at the proton q₀ and
rationalised to 40 significant digits. Decimals here are rounded for display only.

**Method change, before any result was read.** The first version summed the placements
once per bond. It finished ⁸Be and ¹²C but timed out on ¹⁶O. It was replaced by one
forward and one memoised backward pass, which is the same exact sum. The two versions agree
exactly on every ⁸Be and ¹²C row.

## Production's edge weights λ_e = s_e · d_kind

| kind | in 1 cell | 2 cells | 3 cells | 4 cells |
|---|---:|---:|---:|---:|
| pn | 0.3428 | 0.3254 | 0.3089 | 0.2932 |
| pp, nn | 0.1034 | 0.0982 | — | 0.0885 |

The pn bonds weigh 3.31 times the like bonds. More cells around a bond lower its weight by
q^(−1/2) per cell. No bond in these clusters is lone.

## Additive ground state under W (largest Σ λ_e, at most three bonds per nucleon)

| nucleus | bonds | full | saturates |
|---|---:|---:|---|
| ⁸Be | 11 | 12 | no |
| ¹²C | 17 | 18 | no |
| ¹⁶O | 24 | 24 | yes |

## Weighted mixtures

Spread is the largest per-nucleon gap between a nucleon's most- and least-used bonds;
an even split is 0. "Bonds/nucleon" is the mean number of occupied bonds per nucleon;
saturation is 3.

| variant | ⁸Be spread | ¹²C spread | ¹⁶O spread | ⁸Be bonds/nucleon | ¹²C | ¹⁶O |
|---|---:|---:|---:|---:|---:|---:|
| W (λ_e) | 0.171 | 0.184 | 0.175 | 0.87 | 1.00 | 1.06 |
| WQ2 (λ_e·[2]_q) | 0.269 | 0.298 | 0.279 | 1.33 | 1.49 | 1.55 |
| WQk (λ_e, nucleon [k]_q!) | 0.332 | 0.392 | 0.367 | 1.76 | 1.97 | 2.03 |
| Q2 ([2]_q per bond) | 0.207 | 0.250 | 0.176 | 2.12 | 2.25 | 2.30 |
| Qk ([k]_q! per nucleon) | 0.343 | 0.359 | 0.243 | 2.47 | 2.60 | 2.63 |

¹⁶O occupation by end degrees: under W, 5–5 is 0.196, 5–9 is 0.172 and 9–9 is 0.143.
These are flatter than any unweighted case, but still uneven, and far from full.

## Predictions
- **G1** (no variant gives the even split in ¹²C or ¹⁶O): passes. In ⁸Be the spread is also
  positive.
- **G2** (W ground state saturates in ¹⁶O only): passes.
- **G3** (W mean below 2 pairs per nucleon): passes, at 0.87, 1.00 and 1.06.
- **G4** (Qk above Q2 in every nucleus): passes.

## What this means
- Neither the graph's own weights nor q-strand counting gives an even split of a
  nucleon's total among its bonds, in any variant tested.
- Read as activities in a mixture, production's edge weights are all below 1. So the
  mixture is far from saturated: about one bond per nucleon, against three.
- That last point depends on the absolute scale of λ_e. The probe has no derived energy
  unit to fix it, so read G3 as scale-dependent.
- The even split remains a separate premise of the cap.

Scope (a): production weights at the proton q₀, two q-count readings chosen before the
run, A ≤ 16. Nothing wired.
