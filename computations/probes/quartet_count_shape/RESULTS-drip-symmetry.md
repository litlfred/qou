# Drip-line symmetry diagnostic: results (run after PREREGISTRATION-drip-symmetry.md, commit 7bdae6ab6f)

Mean |error| % / signed median %.

| group | QL-L2 | S (a_kin 11.67) | S′ (13.14, sensitivity) |
|---|---|---|---|
| all (2542) | 2.01 / −0.04 | 4.79 / −4.56 | 5.40 / −5.11 |
| A ≤ 20, \|N−Z\| ≥ 5 (25) | 29.55 / +20.86 | 19.64 / −16.53 | 25.64 / −22.36 |
| A ≤ 20, \|N−Z\| ≤ 2 (42) | 7.54 / +1.16 | 9.69 / −1.94 | 10.19 / −2.07 |
| 21–40 | 5.87 / +2.95 | 4.40 / −2.44 | 5.16 / −3.18 |
| 41–100 | 1.75 / +0.53 | 3.47 / −2.95 | 3.83 / −3.27 |
| 101–150 | 1.30 / +0.04 | 3.66 / −3.73 | 4.15 / −4.23 |
| 151–300 | 0.94 / −0.41 | 5.37 / −5.87 | 5.99 / −6.48 |

Prediction 1 (light neutron-rich median below +10 %): **hit** (−16.5 %; it overshoots).
Prediction 2 (A > 150 median below −4 %): **hit** (−5.9 %).

Interpretation (fixed in the preregistration): the light excess is a symmetry cost that the base lacks only where the
like weight cannot supply it, and a bulk D²/A term is the wrong form. It overshoots the light neutron-rich nuclei and
double-counts in heavy ones, where the like weight w < 1 already carries the cost. A surface or drip-line form is needed.
Neither arm is adopted.

Correction (2026-12-18, after `LikeWeightSymmetryContent.lean`): the like weight carries only (3/2)(1 − w)b·D²/A = 0.724·D²/A,
about 6 % of the kinetic term, so the double-counting reading above is not supported; the heavy-band balance includes a
compensation not yet identified. See docs/audits/2026-12-18-like-weight-symmetry-content.md.
