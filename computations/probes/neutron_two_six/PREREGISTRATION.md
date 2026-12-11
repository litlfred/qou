# Preregistration: is the [2]⁶ a natural weight or a double count? (pass 7)

Written 2026-12-07, before any computation for this pass. Follows pass 6.

## Facts read before writing this (no computation)

- Share (Markov): ε_share = Tr_s(K^{⊗3}β)/[2]³. Per-state (owner ruling 2026-12-05):
  ε̂ = Tr_s(K^{⊗3}β)/dim W_s with dim W = 3, so ε̂ = ([2]³/3)·ε_share
  (`SectorStateNormalisation.perState_eq_share`).
- The per-state value divides a quantum (K-weighted) trace by a classical dimension.

## Tests, fixed now

D1. Normalisation double count. A factor double-counts the normalisation if it changes the
    classical (q = 1) value of the cell. The ruled classical value is 2
    (`classical_value_sector_normalised`). Predict: the release factor ([2]/2)³ tends to 1,
    so the classical value stays 2. No double count of the normalisation constant.
D2. Same-factor check. Write [2]³/3 = (8/3)·([2]/2)³. Predict: the per-state ruling already
    contains one quantum/classical ratio ([2]/2)³, and the release adds a second, identical one.
    The corrected cell is then (8/3)·([2]/2)⁶·ε_share·q⁻²·E0.
D3. Power scan. With the classical constant 8/3 fixed, scan q⁻²·([2]/2)^k, k = 0..9, against
    F_req relative to the share × 8/3 cell. Predict: only k = 6 lands within 0.01 %.

## Verdict rule

If D1 holds, the [2]⁶ is NOT a double count of the normalisation. Whether the two identical
ratios come from two separate operations (sector division and strand return) is a modelling
choice for the owner. The data cannot separate them, and I will say so.
