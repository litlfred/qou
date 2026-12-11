# The light band under the TF edge rule: the A >= 4 domain does not carry over

**Date:** 2026-12-07 · **Preregistration:** [`PREREGISTRATION-TF.md`](../../computations/probes/light_band_shell/PREREGISTRATION-TF.md) (own commit 9edfeb3f8c1) · **Probe:** `light_band_tf_probe.py` → `tf.out.txt`, `light-band-tf.witness.json` · Scope (a); nothing wired; no Lean. Follows PRs 12659, 12670, 12678 and 12667 (TF).

## Literature
As in PR 12659 and PR 12670. TF is the PR 12667 Reading (Turaev and Viro 1992 boundary class), not re-derived.

## Preregistered result (AME nuclides with measured binding, 2 <= A <= 20, n = 101)
| | TF | TF + ladder |
|---|---|---|
| mean \|error\|, 2 <= A <= 20 | 21.78 % | 46.49 % |
| mean \|error\|, 4 <= A <= 20 (n = 98) | 21.61 % | **33.42 %** |
| share of the rise carried by ²H, ³H, ³He | | **54 %** |

Q1 held (the band more than doubles). **Q2 failed** (+11.8 points on A >= 4, needed < 1.5). **Q3 failed** (54 %, needed >= 80 %).

## Unregistered diagnostics (run after; arithmetic)
- On the same 93-nuclide population as PR 12678 (rows_cache, A >= 4): TF 13.40 % → TF + ladder **23.58 %** (+10.2 points), against N3 14.55 % → 15.13 % (+0.6).
- The A >= 4 rise sits on drip-line, strongly asymmetric nuclides: ⁴Li, ⁴H, ⁸C, ⁷B, ¹⁰N, ¹¹O, ⁹C, ⁸He (top ten contributors). There the ladder's asymmetry term d(N−Z)²/8, with d = 8 eps_F/(3A), is 14 to 23 MeV. TF under-binds 60 of 98 light nuclides, so the subtraction makes them worse; N3 over-binds them, so the same subtraction helped.

## Verdict
The PR 12678 domain A >= 4 is right for the N3 row it was made for, but it is not a property of the ladder: the ladder's light-nucleus cost depends on the base edge rule's sign. On TF the ladder costs light nuclei 10 points even with ²H and ³H excluded. A TF-based ladder row would need its own domain or a smaller light-A asymmetry coefficient, and the d ∝ 1/A scaling, already too steep for odd-odd staggering (PR 12670), is the common suspect. Nothing is wired; no row changes.
