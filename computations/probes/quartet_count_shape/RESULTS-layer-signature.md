# Layer signature of the exact FCC Pauli ladder: results (run after PREREGISTRATION-layer-signature.md, commit 8901a48283)

158 strata, 413 steps away from N = Z.

| | median δ (MeV) | share δ > 0 | permutation p | median ρ |
|---|---|---|---|---|
| base QL-L2 (preregistered) | −2.72 | 27.8 % | 1.00 | −0.39 |
| A 0–49 / 50–109 / 110–159 / 160–309 | −3.59 / −3.46 / −3.36 / −0.83 | | | −0.36 / −0.50 / −0.55 / −0.16 |
| post-hoc control: base without production's shell term | −0.65 | 43.0 % | 0.25 | −0.10 |

Prediction 1 (median δ > 0): **missed**. Prediction 2 (p < 0.05): **missed**. Prediction 3 (ρ in [0.5, 2]): **missed**.

Interpretation (fixed in the preregistration, case "1 or 2 fails"): at matched |N − Z| the residual shows no sign of the
FCC oscillator layers; the kink result was convexity only, and the smoothed reading of conj:layer-spacing-law stands as
far as this test can tell.

Post-hoc control (`layer_signature_noshell_control.py`, not preregistered): the strongly negative δ comes from
production's shell term. Without it there is no signature either way (p = 0.25). The shell term's levels carry
spin–orbit shells (closures 28, 50, 82, 126), which are not the oscillator closures 2, 8, 20, 40, 70 per species of the
FCC taxicab layers; its steps fall where the layer ladder is flat, hence the opposite sign. So the fine structure of the
exact layer ladder is not seen, and the shell steps already in production would be double-counted by it. What the
data leave for a ladder is the smooth part, the a(A) of the conjecture. Nothing is adopted.
