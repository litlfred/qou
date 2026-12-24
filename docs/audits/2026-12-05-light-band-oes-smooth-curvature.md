# Light-band odd-even staggering: the signature is level spacing plus smooth curvature (bean `qou-r6r0`)

Diagnostic record. Nothing is wired. Preregistration `computations/probes/light_band_oes/PREREGISTRATION.md`
(committed 231f9b3fb before the probe ran). Probe `smooth_curvature_oes_probe.py`, witness
`light-band-oes-smooth-curvature.witness.json`. Lean `QOU/Nuclear/OddEvenSignatureCurvature.lean`.

## Literature first

Satuła–Dobaczewski–Nazarewicz, PRL 81 (1998) 3599: the three-point filter at even centres carries
about half the single-particle gap; Bender–Rutz–Reinhard–Maruhn, EPJA 8 (2000) 59 (nucl-th/0005028):
the three-point formula assumes the second derivative of the smooth energy is negligible and the
authors say this "is not so well fulfilled in some cases". Read from ar5iv text; the passage on
symmetry-energy contamination specifically was not found in the part fetched, so that attribution
is **not verified**.

## Exact statement (Lean, sorry-free, generic commutative ring)

With `sig B m = 2(Δ3(2m) − Δ3(2m+1))`: `sig_pairing` a pure parity term contributes **0**;
`sig_quadratic` a smooth `c0 + c1 x − a x²` contributes **4a**; `sig_decomposition` ladder + smooth +
pairing gives `d + 4a`. So the even-minus-odd Δ3 difference never measures pairing. It is level
spacing plus smooth curvature. (The ladder value `d` enters as a hypothesis on second differences,
not derived here.)

## Result (A 17–56, MeV; signature S = mean Δ3(even) − mean Δ3(odd))

| | N | Z | mean |
|---|---|---|---|
| AME2020 | 0.902 | 1.571 | 1.237 |
| production model, smooth curvature only (bond part + Coulomb) | 0.971 | 1.128 | 1.050 |
| D17 half gap ε/2 | | | 0.592 |
| model smooth + ε/2 | 1.563 | 1.720 | 1.642 (1.33 × AME) |

Along N the production bond curvature alone (0.94 strong, 0.03 Coulomb) already equals the AME
signature (1.08 ×). So the "missing half" is not missing along N: D17 compared ε/2 with the whole
signature while the model's own smooth curvature already supplies it, and adding ε/2 overshoots
(1.73 ×). Along Z the sum is 1.09 × AME. Bands 57–150 and 151–300: sum/AME 0.91 and 0.67.

## Preregistration verdicts

| | prediction | measured | verdict |
|---|---|---|---|
| P29 | model smooth signature in [0.40, 0.90] | 1.050 | **failed high** |
| P30 | ε/2 + smooth within ±20 % of AME | 1.33 × | **failed high** |
| P31 | Coulomb Z positive; model Z−N within ±40 % of AME 0.67 | Coulomb Z +0.295; model Z−N 0.157 (0.23 ×) | **failed**: Coulomb sign held, Z−N difference far short |
| P32 | heavier bands within ±30 % | 0.91 (held), 0.67 (failed) | **failed** (second band holds, third does not) |

## What this does and does not say

* Scope-(a). The bond curvature of 10.96 MeV per (N−Z)²/A is the one in PR #11262; the signature
  arithmetic is exact, the comparison is numerical at the AME boundary.
* Overlap, not independence: the oscillator ε/2 (D17) and the bond curvature are both
  mean-field curvature of the same nuclei, so their sum double counts along N. I did not try to
  split them; a split would need a derived level spacing (`qou-jn4w`).
* The one structural residual is Z-specific: AME has Z − N = 0.67 MeV, the model 0.16. Coulomb
  contributes only +0.27 of it along Z. Where the other ~0.4 comes from is open (a candidate would be
  Wigner/pn-pairing structure at N = Z, which this probe does not test).
* No pairing strength is inferred and none should be added on this evidence: the signature is
  provably blind to pairing.

## Options (for the owner thread)

1. Leave open; record in `qou-r6r0`. Default.
2. Preregister a Z−N test: restrict to N = Z ± 2 nuclei vs the rest, to see whether the Z excess is
   Wigner-like.

## Follow-up D19: is the Z excess N≈Z structure? (no)

Preregistration `PREREGISTRATION_ZN.md` (committed before the run); probe `zn_wigner_split_probe.py`;
witness `light-band-oes-zn-wigner-split.witness.json`. A 17–56, signature in MeV, near = |N−Z| ≤ 2
(about 100 centres per direction), far = |N−Z| > 2 (about 190).

| | AME N | AME Z | AME Z−N | model N | model Z | model Z−N |
|---|---|---|---|---|---|---|
| near | 1.468 | 1.763 | 0.295 | 2.724 | 3.263 | 0.539 |
| far | 0.591 | 1.469 | 0.879 | 0.039 | −0.046 | −0.084 |

| | prediction | measured | verdict |
|---|---|---|---|
| P33 | AME Z−N near/far ≥ 1.5 | 0.34 | **failed**: the Z excess is in the far group, not at N≈Z |
| P34 | model near/far ≤ 1.2 | −6.4 (model far is ≈ 0) | held trivially |
| P35 | ≥ 70 % of the shortfall in the near group | −16 % | **failed** |

The A 57–150 band gives the same ordering (near/far 0.80, share 2 %).

**Reading.** The Wigner-type explanation of the Z−N residual is not supported. A sharper fact
shows up: the model's staggering signature is concentrated near N = Z (2.7–3.3 MeV, against AME
1.5–1.8) and is essentially zero away from it (0.04), while AME keeps 0.6 (N) and 1.5 (Z) there.
So the 1.05 MeV band mean in the main table is an average of an over-large near-N=Z signature and a
missing far-from-N=Z one; it does not mean the smooth curvature is right at each nucleus. Why the
model's far-group curvature vanishes is not diagnosed here (scope-(a): a diagnostic, no
structural exclusion). Nothing wired.
