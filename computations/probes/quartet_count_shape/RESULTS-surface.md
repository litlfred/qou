# Surface-quartet shape test: results (run after PREREGISTRATION-surface.md, commit 891779479a)

Medians in MeV per quartet. f_s is the fraction of 2p2n quartet cells that have a vertex of degree < 12.

| A band | n | f_s | R/n_q | R/n_qs | R/n_qs, all four vertices on the surface (secondary) |
|---|---|---|---|---|---|
| 21–40 | 155 | 0.96 | 3.75 | 3.92 | 36.7 |
| 41–60 | 179 | 0.97 | 4.61 | 4.81 | 30.7 |
| 61–100 | 419 | 0.87 | 3.02 | 3.67 | 79.1 |
| 101–150 | 627 | 0.78 | 2.34 | 3.00 | 190.5 |
| 151–300 | 1067 | 0.67 | 1.31 | 1.97 | 110.3 |

Spread across bands: R/n_q 2.51, R/n_qs **1.45**, secondary 5.21.

Prediction 1 (S(R/n_qs) < S(R/n_q)): **hit**.
Prediction 2 (S(R/n_qs) ≤ 0.5): **miss**. The surface fraction only falls from 0.97 to 0.67 over these clusters, while the
per-quartet residual falls by 3.5×.

Reading: the surface carries part of the fall-off, about a third of it in log terms, but not all of it. Even per surface
quartet the residual falls by 2.4× from A 41–60 to A 151–300. The secondary definition (all four vertices on the
surface) is worse and is not a candidate. No coefficient is fitted; nothing is wired. What remains open is an
A-dependence of the quartet weight that neither the bulk count nor the surface count explains.
