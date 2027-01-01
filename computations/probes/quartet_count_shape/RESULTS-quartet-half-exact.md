# Quartet cell at exactly ½: results (run after PREREGISTRATION-quartet-half-exact.md, commit 5769a62a54)

Script `quartet_half_exact_rows.py`, witness `quartet-half-exact.witness.json` (mpmath 50 digits, 2542 nuclides).
Cell per complete quartet: ½·(4 + 2w)·b = 6.3527 MeV, against Δ(q₀)·(4 + 2w)·b in QL. Correction to the
preregistration's bound text: it says "cell 12.7 MeV"; the cell is 6.35 MeV. The bound it derives (1.9·10⁻⁴ MeV per
quartet) is computed from (½ − Δ)(4 + 2w)b and is right.

Mean |error| % / signed median % (QL rows reproduced from loop-half-rows.witness.json to every printed digit):

| band | QL-H | QH-H | QL-L2 | QH-L2 |
|---|---|---|---|---|
| all | 2.919 / −1.904 | 2.919 / −1.903 | 2.008 / −0.043 | 2.008 / −0.042 |
| A ≤ 20 | 13.993 / +5.482 | 13.994 / +5.483 | 13.986 / +5.510 | 13.986 / +5.510 |
| 21–40 | 5.723 / +2.508 | 5.723 / +2.509 | 5.873 / +2.947 | 5.873 / +2.947 |
| 41–60 | 3.036 / −1.845 | 3.036 / −1.844 | 2.611 / −0.931 | 2.611 / −0.931 |
| 61–100 | 1.256 / −0.377 | 1.256 / −0.377 | 1.377 / +0.857 | 1.377 / +0.858 |
| 101–150 | 1.995 / −1.656 | 1.995 / −1.656 | 1.300 / +0.040 | 1.300 / +0.040 |
| 151–300 | 2.703 / −2.660 | 2.702 / −2.659 | 0.943 / −0.415 | 0.943 / −0.414 |

Largest shift in mean |error|: 0.00048 points (QH-H, A 151–300).

- Prediction 1 (every shift below 0.001 points): **hit**.
- Prediction 2 (no signed median moves towards underbinding): **hit**.
- Prediction 3: light band reported above.

Reading: the switch from Δ(q₀) to the braid-invariant ½ is invisible in the score (largest change 5·10⁻⁴ points).
The choice is made by derivation alone (`QuartetCellShareInvariant.share_half`), and the scorecard gives no reason
against it. Production is unchanged; wiring ½ needs the owner's own tap.
