# Ladder-plus-edge-share Conditional row: domain A >= 4

**Date:** 2026-12-07 · Owner card tap 01:36Z, "Do all of these" (restrict the ladder row to A >= 4). Scope: the Conditional row `binding_pauli_ladder_edge_share` only; never Derived; no Lean change.

## Why
- PR 12659: ²H alone carries 11.0 of the 13.0-point light-band rise, ³H another 1.45. The ladder's odd-odd step d/2 = 4 eps_F/(3A) is +23.3 MeV at A = 2 and +11.7 MeV at A = 3.
- PR 12670 (preregistered): the step is supported where it can be tested (odd-odd nuclides with four even-even diagonal neighbours, A >= 10). No staggering test reaches A <= 3, so A >= 4 is the domain where the ladder has evidence, not a fit.

## What changed
| | before (all A >= 2) | after (A >= 4) |
|---|---|---|
| n | 2542 | 2540 |
| LE mean / weighted | 3.43 / 1.98 % | **2.97 / 1.97 %** |
| light (A <= 20 → 4 <= A <= 20), LE vs E | 27.3 vs 14.3 % | **15.13 vs 14.55 %** |
| production on the same set | 6.11 % | 6.08 % |

The probe `ladder_plus_edge_share_probe.py` adds the classes `all A>=4` and `light 4<=A<=20` (no old key moves); the scorecard row reads them and still states the all-A >= 2 value. The epistemic note now carries the domain and the reason.

## Not changed / found on main
- `ACCURACY.md` row "3D q-Tetrahedral, SU(4) Casimir column" (commit 58725b7881e) has no generator; `--write` drops it, so it is kept by hand here and `generate-accuracy-scorecard.py --check` fails on main and on this branch for that reason alone.
- `accuracy-headlines.witness.json` q0Value regenerated at full precision (it was a float64 string on main).
