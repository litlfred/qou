# Pauli ladder at the corpus oscillator quantum ħω(A): results (run after PREREGISTRATION-layer-quantum-ladder.md, commit c7723976e6)

ħω(16) = 11.789 MeV, ħω(208) = 5.014 MeV (production shell term's value). Per-label layer counts 1, 3, 6, 10, 15, 21 on
all four cosets (Lean `FccLayerOscillatorCount`).

| group | QL-L2 (mean abs / signed median, %) | LQ = QL-L2 − ladder cost |
|---|---|---|
| all | 2.01 / −0.04 | 3.23 / −1.74 |
| A ≤ 20 | 13.99 / +5.51 | 11.72 / −0.07 |
| A ≤ 20, \|N−Z\| ≥ 5 | 29.55 / +20.86 | 17.74 / −0.31 |
| 21–40 | 5.87 / +2.95 | 5.09 / +1.85 |
| 41–100 | 1.75 / +0.53 | 2.64 / −0.87 |
| 101–150 | 1.30 / +0.04 | 2.57 / −1.41 |
| 151–300 | 0.94 / −0.41 | 2.92 / −2.51 |

Prediction 1 (light neutron-rich median within ±10 %): **hit** (−0.31 %, from +20.86 %).
Prediction 2 (A > 150 median within ±3 %): **hit** (−2.51 %), but the mean error triples (0.94 → 2.92 %).
Prediction 3 (all mean below 2.01 %): **missed** (3.23 %).

Interpretation (fixed in the preregistration, case "1 holds, 2 or 3 fails"): the ladder at ħω(A) has the right size in
the light band and double-counts in the bulk. Cost at ²⁰⁸Pb 70.2 MeV. Its smooth part is analytic: with K filled
layers per label holding C(K+2,3) states and 3·C(K+2,4) quanta, E(n) ≈ (6n)^{4/3}/8 per label, so the bulk cost is
ħω·(D²/4)(3A/2)^{−2/3} ≈ 5.7·D²/A MeV (²⁰⁸Pb 52.7 MeV smooth, the rest the closed-layer jumps).

Correction to the preregistration's disclosed risk: the like weight carries only 0.724·D²/A (6.7 MeV at ²⁰⁸Pb;
docs/audits/2026-12-18-like-weight-symmetry-content.md), too little to be the double count. The candidate is the
quartet cell's Wigner term, linear in |N − Z|: w₄/4 = 1.588 MeV per unit, 69.9 MeV at ²⁰⁸Pb, the same size as the
ladder's 70.2 MeV there. That audit already flagged an unidentified heavy-band compensation; this is it, to be derived.
Nothing is adopted. Next: derive whether the quartet Wigner term and the ladder count the same Pauli cost; no scaling.

Superseded reading (2026-12-18, DIAGNOSTIC-ladder-vs-quartet-wigner.md): along isobars the base, which already holds
the quartet term, still overbinds with a ladder-sized slope, so the ladder and the quartet term are not the same cost.
The heavy miss is a D-independent shortfall the ladder exposes, not a double count.
