# Preregistration: the nine Delta = 0 insertions on beta_Bor (bean qou-5788)

Written before the first run. Exact integers, no measured value, no q.

Context. `mixed_sign_cyclic_square_does_reopen_milnor_probe.py` asserted "Delta = 0 is never reached in any sign pattern". On the beta_Bor intra word (PR 15964 re-score) 9 of 3024 spanning insertions reach Delta = 0.
Question. In those nine, is mubar nonzero (an integer Milnor invariant of a perturbed triple) or zero? Which isotope, sign pattern, position, generator?
Method. Reuse the probe's own sweep loop and its `analyse` and `mubar`, unchanged; log every spanning insertion with all three linking numbers zero.
Predictions (before the run): (1) exactly 9 such cases (reproduces the witness); (2) mubar is an integer at Delta = 0, and I do not predict its sign or whether it is nonzero; (3) the cases are not confined to one sign pattern (sign-independent join means span3 equal for all patterns, but linking values depend on signs).
Scope: this decides how the claim is RESTATED. It does not touch the Lean theorem about the unperturbed carrier.

## Result (run 2026-12-19, `python3 -I probe.py`, output in probe.out.txt)
- Prediction 1 held: 3024 spanning insertions, 9 with all three pairwise linking numbers zero.
- Prediction 2: in all nine, Delta = 0 and mubar = 1 (an integer, nonzero).
- Prediction 3 FAILED: all nine are the ALL-POSITIVE pattern (1,1,1,1) (4He x2, 6Li x3, 8Be x2, 10B x2), none is mixed-sign. The sibling claim "all-positive never reaches Delta = 0" (0 of 188) is the one that fails on beta_Bor (9 of 189), so the flip is in the arm the merged 2026-09 probe tested, not in the mixed-sign arms.
- Restatement proposed for the probe's assertion `Delta_zero_is_never_reached_in_ANY_sign_pattern`: true on the grouped word, false on beta_Bor, where 9 of 3024 reach Delta = 0, every one all-positive with mubar = 1. A genuine integer triple invariant, so on beta_Bor a cyclic-square insertion CAN produce a Milnor triple that is defined and nonzero. Scope-(a): sampled positions (8 per isotope), four isotopes, one insertion shape. Does not touch the Lean theorem on the unperturbed carrier (control A is unchanged).
- Not done: editing the original probe's assertion or its witness text; retiring anything. Left for the bean's decision.
