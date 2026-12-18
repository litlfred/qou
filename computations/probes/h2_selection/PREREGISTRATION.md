# Preregistration: is there an H2 selection rule from crossings in H_6(q)?

Written and committed before the probe runs. Follows PR 14078 (h2_sign: block sign u = 1 - 2e_(2,1) is NOT conserved by T_3).

**Correction recorded first.** The "extra marker strand" idea (H2 = H plus one strand) gives a conserved strand-number *grading*, not a Z2 *symmetry*: a grading says each operator has a definite number of marker strands, not that operators with an odd number are absent. So by itself it forbids nothing. It is not tested as a selection rule.

**What is tested.** A selection rule needs a vanishing. Slots: A in {e_(3), e_(2,1)} on strands 1-3, B on strands 4-6 of H_6(q), exact at q = 2. For the joining crossing T_3 (positions 3,4):
- T1: compression C(A,B) = (A x B) T_3 (A x B), for all four (A,B). Prediction: all nonzero, including the mixed ones, so no mixed-sector vanishing.
- T2: exchange X(A,B) = (A x B) T_3 (B x A) for the two mixed pairs. Prediction: nonzero (the crossing swaps the slots; if it vanished the odd sector would decouple).

**Pass / fail.** A selection rule that forbids odd-H2 terms is supported only if C(3,21), C(21,3) or X vanish while C(3,3), C(21,21) do not. Otherwise: negative, scope (a): crossings of two Hecke slot projectors alone give no Z2; the symmetry stays a premise.
