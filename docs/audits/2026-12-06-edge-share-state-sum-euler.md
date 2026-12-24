# Edge-share exponent from an Euler-count state sum: negative (counts only)

Scope (a). Preregistered first (`computations/probes/edge_share_state_sum/PREREGISTRATION.md`). Probe `state_sum_probe.py`, witness `state-sum.witness.json`. mpf only, `set_compute_dps(30)`. Nothing wired. AME2020 is the comparison only.

## Literature first, and the pasted formula
The review thread (qou#12285) checked the pasted Turaev-Viro / Kirchhoff-Tellegen state-sum against the monograph. It is **not grounded**: `kirchhoff-tellegen-ckm-light-binding.md` and `KirchhoffTellegenLightBinding.lean` give determinants for A = 2, 3, 4 only (open chain has no cross term, b3(P3) = -0.0887 MeV; class with no instance, scale 35.89 MeV); there is no general-complex state sum, no face-gluing weight [2]_q^chi_local, and nothing on edges between alpha clusters. Turaev-Viro appears only as the hinge coupling eta_TV and in the negative octahedral probe `2026-12-05-octahedral-turaev-viro-weight.md`. So the candidates below are my own Readings. Earlier exponent attempts: `2026-12-06-binding-gaps-status.md` §4.1 and `2026-12-06-edge-share-cycle-rank.md`.

## Candidates (x in s = z_D^x, V = A, chi = V - n_e + n_t)
S1 chi/n_e; S2 (n_t+1)/n_e (faces plus one global normalisation); S3 (n_t-1)/n_e; baseline T n_t/n_e.

## Result (2542 nuclei, corpus Coulomb default cell, production shell, no ladder; mean / weighted %)
| set | T | S1 | S2 | S3 |
|---|---|---|---|---|
| all | 3.92 / 3.90 | 32.24 / 34.45 | 3.90 / 3.87 | 3.99 / 3.94 |
| A ≤ 8 (16 nuclei) | 13.17 / 13.74 | 24.53 / 23.54 | 15.75 / 13.81 | 17.66 / 14.37 |
| light A ≤ 20 | 14.31 / 11.14 | 33.25 / 30.01 | 14.49 / 10.96 | 15.41 / 11.43 |
| medium | 4.59 / 4.05 | 23.22 / 22.59 | 4.64 / 4.13 | 4.54 / 3.99 |
| heavy A ≥ 60 | 3.35 / 3.88 | 33.58 / 34.97 | 3.31 / 3.84 | 3.39 / 3.91 |

Predictions: P1 (S1 fails badly) held. P2 (S2, S3 move the all-nuclei mean by < 0.3 points) held. **P3 failed for S2**: it does not help light nuclei (14.49 against 14.31) and slightly worsens medium (4.64 against 4.59). Neither a +1 nor a -1 beats the plain triangle count on the light set; the ±1 is a choice of convention the data do not reward.

## Not tested
The table holds counts only, not the cluster graph. So the 8Be bridge sign, any cycle-versus-path structure of a determinant, and the cell-to-edge transition from a real determinant on the FCC graph are untested. Testing them needs per-nucleus graphs and a determinant defined for A > 4, which the corpus does not have.

## Reading
Euler-count state sums do not fix the exponent. The exponent stays assumed; what would derive it is a determinant or trace on the actual contact graph, defined beyond A = 4, which is not in the corpus.
