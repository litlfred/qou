# Preregistration: layer spacing omega(A) and the ladder coefficient (issue pending, bean qou-8d6i)

Committed before any candidate row is scored. Scope (a). Nothing Derived, nothing rebaselined, no AME value in a derivation
(AME2020 is the comparison side). mpmath only. Same scoring sets as `computations/pauli_ladder_conditional.py`
(2542 binding rows; 1009 composite beta- Q rows), same ladder, same no-shell convention. Only a(A) changes.

## Not blind (stated in advance)
`diagnose.py` was run before this file was finished. It fits, from AME, the quadratic-in-Z part of the model residual of odd-A chains
(diagnostic only, no row uses it). It showed a needed coefficient a* that is small at A about 20-60 (3 to 8 MeV) and rises to 15-29 MeV for A >= 57,
i.e. a*/(L+2) near 2.5 to 3 MeV x12, so omega about 30 MeV under the fixed-spacing form. Candidate omega values below were fixed from the corpus list
(thread brief) and from eps_F, which production already holds, before scoring; the coincidence of eps_F with the diagnostic is therefore NOT a blind prediction.

## Families (a(A) is the asymmetry coefficient; ladder spacing d = 8 a/A; L(A) from 3A = 2L(L+1)(L+2), `fold_level_spacing.py`)
| id | form | status |
|---|---|---|
| R | a = a_kin = eps_F/3 (radius law, flat) | production Conditional row, baseline |
| F(w) | a = (L+2) w/12 (fixed layer spacing w) | `UniformLayerSpacing` + closure law, Lean class to be compiled |
| M(w) | a = a_kin + (L+2) w/12 (radius-law bulk plus fixed isospin spacing) | Lean class to be compiled |
| S | a = a_inf (1 - 3/(L+2)): outer layer (fraction 3/(L+2) of sites) degenerate, no ladder (Lean item 7) | needs a_inf, which is not derived; only a_inf = eps_F/3 and eps_F tried |
w candidates (no scan): eps_F = 35.02, E0[3]_q = 12.74, a_kin = 11.67, E0 = 4.19 (E0 = m_e/(q(q-1))). Decoy null: 200 values w = 10^(-1 + 2 k/199) eps_F, k = 0..199 (deterministic grid, no RNG).

## Predictions
- P1: F(eps_F) lowers the mean binding error of A >= 57 against R and raises it for A 17-56 (a(37) = 14 against a* = 3).
- P2: F(E0), F(E0[3]), F(a_kin) are indistinguishable from "no ladder" (a too small by a factor 3 or more); they do not improve any band against R.
- P3: F(eps_F) lies inside the best decile of the decoy grid by total mean binding error, and is NOT distinguished from its neighbours by shape alone (the optimum basin is wide); I will therefore not call it evidence.
- P4: composite beta- Q median error improves for F(eps_F) against R (R is 69.2 %).
- P5: M(w) with w in the list is between R and F; no improvement over F(eps_F).
Reported: mean and median |dB|/B and |dQ|/Q overall and by band, decoy rank, per-family verdict. A Conditional row is wired only for a family with a compiled Lean class and a result no worse than R in the total mean binding error; a row that improves one band and worsens another is labelled so.
