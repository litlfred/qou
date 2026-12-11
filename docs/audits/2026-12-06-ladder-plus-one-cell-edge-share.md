# Pauli ladder on the one-cell edge share (scope a; the ladder variant is worse than the share alone)

Preregistration `computations/probes/ladder_plus_one_cell_edge_share/PREREGISTRATION.md` (committed before the run); probe, output and witness in the same directory. Same 2542 AME2020 nuclei and cache convention as `2026-12-05-ladder-plus-edge-share.md`: corpus Coulomb at its default cell, shell term fixed per nucleus from the production witness, ladder `ladder_shift` with eps_F = 35.0196 MeV, proton pin, mpmath 30 dps. 4He is not in this population (its row is absent from the cache), so the 4He figure stays PR 12412's (-28.7 to -23.7 %, recomputed shell).

## Literature first
No new source; see `2026-12-06-one-cell-edge-share-rule-class.md` and `2026-12-05-ladder-plus-edge-share.md`.

## Results (mean |error| % / weighted %)
| arm | all | light A<=20 | medium | heavy A>=60 |
|---|---|---|---|---|
| P production, s = 1/2 | 6.11 / 4.55 | 15.79 / 13.72 | 11.36 / 11.48 | 4.87 / 4.23 |
| **L1** z_D for t_e <= 1, no ladder | **2.91 / 2.14** | 13.70 / 10.50 | 6.19 / 5.92 | 1.92 / 1.95 |
| L1E ladder on L1 | 5.84 / 4.07 | 33.12 / 15.52 | 9.11 / 8.83 | 4.12 / 3.83 |
| LE existing row (control, reproduces 3.43 / 1.98) | 3.43 / 1.98 | 27.32 / 11.18 | 5.95 / 5.85 | 1.98 / 1.78 |
Median signed error: P -5.34 %, L1 -0.13 %, L1E -4.45 %, LE -1.46 %.

## Predictions, failures first
- Q2 failed: the ladder does not lower the heavy error of L1 (1.92 to 4.12 %), it more than doubles it; light also worsens (13.7 to 33.1 %).
- Q3 failed: L1E (5.84 / 4.07) is worse than LE (3.43 / 1.98) on both metrics.
- Q4 failed: L1E light 33.1 % is above LE's 27.3 %.
- Q1 held: L1 with the cached shell gives weighted 2.14 (same as PR 12412) and mean 2.91 against 3.25 there (0.34 apart; different population, 2542 against 2548, and fixed rather than recomputed shell).

## What it means
The ladder is a subtraction that corrects an over-binding; the uncapped Markov-power share over-binds the bulk (median +2.8 %), so the ladder helps LE. L1 does not over-bind (median -0.13 %), so subtracting the ladder from it only under-binds (median -4.45 %). The two additions are substitutes, not complements. The best-scoring scorecard arm on this set is L1 alone: mean 2.91 %, weighted 2.14 % (LE: 3.43 %, 1.98 %; L1 wins mean, LE wins weighted), and L1 needs no ladder conjecture.
