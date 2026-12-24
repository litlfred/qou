# Edge-share exponent as cycle rank: negative

Scope (a). Preregistered first (`computations/probes/edge_share_cycle_rank/PREREGISTRATION.md`). Probe `cycle_rank_probe.py`, witness `cycle-rank.witness.json`. mpf only. Nothing wired. No empirical input in the exponent; AME2020 is the comparison only.

## Literature first
Corpus only: `2026-12-05-markov-step-per-cell-exponent.md`, `2026-12-05-face-lettered-tait-word.md`, `2026-12-05-yd-fresh-strand-face-letter.md`, `2026-12-06-binding-gaps-status.md` §4.1 (six earlier exponent attempts). Cycle rank was not among the five counts of PR 12242. Disclosed limitation: no library search beyond the 12-05 re-review, which found nothing for this gap.

## Question
Replace the triangle count n_t by the cycle rank b1 = n_e − A + 1 of the bond graph (one Markov step per independent loop; a tetrahedron has 4 triangles but 3 independent loops).

## Result (2542 nuclei, corpus Coulomb default cell, production shell, no ladder; mean / weighted |error| %)
| set | n_t/n_e (N3) | b1/n_e |
|---|---|---|
| all | 3.92 / 3.90 | 15.35 / 16.96 |
| light A ≤ 20 | 14.31 / 11.14 | 18.02 / 14.84 |
| medium | 4.59 / 4.05 | 8.47 / 7.78 |
| heavy A ≥ 60 | 3.35 / 3.88 | 16.28 / 17.35 |

Predictions: P1 (b1 < n_t for all 2540 nuclei with n_t > 0 and n_e > A) held. P2 (larger share, heavy over-binds, mean worse than 3.92 %) held. **P3 (light improves) failed**: light also worsens, 14.31 to 18.02 %.

## Reading
The data want an exponent near the triangle count, and the independent-loop count is too small by about the number of relations among triangles, so it over-binds everything (median signed +15 %). Scope (a): this excludes cycle rank as the sole count, not loops as an ingredient. The exponent n_t/n_e stays assumed; nothing is wired. Next honest step is a statement fixing why faces, not loops, are the cells (PR 12264 shows a single crossing per face gives z_D per face only by construction).
