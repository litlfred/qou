# Blind kink test of the FCC Pauli ladder: results (run after PREREGISTRATION-ladder-kink.md, commit 8ead506f0e)

73 isobars kept. Δs = slope of the base residual (QL-L2) against |N − Z| on the ladder's costing set minus on its flat set.

| band | isobars | median Δs (MeV per unit \|D\|) | share Δs > 0 | median Δs / (ħω/2) |
|---|---|---|---|---|
| all | 73 | 2.53 | 95.9 % | 0.82 |
| A ≤ 40 | 9 | 8.60 | 100 % | 1.67 |
| 41–100 | 28 | 2.60 | 100 % | 0.76 |
| 101–150 | 12 | 2.93 | 100 % | 0.95 |
| 151–300 | 24 | 2.02 | 87.5 % | 0.77 |

Prediction 1 (median Δs > 0): **hit**. Prediction 2 (≥ 60 % positive): **hit** (95.9 %). Prediction 3 (size ratio in
[0.5, 2]): **hit** (0.82).

Post-hoc control (`ladder_kink_control.py`, not preregistered): splitting the same isobars at the same rank, or one layer
step (4 in |D|) later or earlier, gives the same bend (medians 2.53, 2.88, 2.10; 100 % and 92 % positive). So the test
shows the residual is convex in |N − Z| with a bend of about 0.8 of the ladder's ħω(A)/2, but it does NOT locate the
bend at the lattice layers: any split of a convex curve passes predictions 1 and 2. Prediction 3 (the size) is the part
that carries information. Nothing is adopted.
A sharper test would use where the layers differ between isobars: the ladder's flat length D₀(A) (0 at closed layers,
16 at A = 208) should anti-correlate with the residual's low-|D| slope across A.
