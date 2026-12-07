# Preregistration: handedness split of the singlet junction (leads 1, 2; PR 12394 part 4)

Written and committed before any variant value is computed. Owner go-ahead 2026-12-06 ("Rewrite engine"). Scope (a), nothing wired, no AME input.

## Method
Copy of `quartet_junction_weight/transfer_engine.py` (exact transfer-matrix, singlet j=0 for even strand counts) with the signs of the two letters of each junction block sign-parameterised. Nucleon words unchanged. Variants of the junction pair (s_{3i+2}, s_{3i+3}): MIXED (+,-) corpus; PRES (+,+); REV (-,-); MIXED2 (-,+).
Validation before use: (V1) variant MIXED reproduces the committed J0(m,m)/b series (-0.3638, 0.5478, 0.2131, -0.1313, -0.1822, -0.4612); (V2) variants PRES/REV at m=1,2 agree with the dense singlet evaluator (S["_eval"] with weight delta_{j,0}) to 15 digits. If V1 or V2 fails the engine result is discarded.

## Lead 1 prediction
J0(m,m)/b for each variant, m=1..6. P1: PRES and REV differ from MIXED by a large factor at every m (as in the all-sector case, 28-30x at m=1,2). P2: at least one variant is positive at m=4 (quartet-quartet). P3: no variant gives J0(4,4)/b in [0.25, 0.45], so negative for the contact weight.

## Lead 2 (cancellation fraction)
rho_m = J0_MIXED(m,m) / J0_PRES(m,m) and the same with REV. A fraction that is a derived quantity would be block-size independent. Prediction P4: rho_m varies by more than 20 % across m = 1..4, so it is not a constant and is not claimed as a weight. If it is constant to 1 %, report it and look for a closed form in q before any claim.

## Bar
Positive only if a variant gives J0(4,4)/b in [0.25, 0.45] AND the variant is derivable as the inter-alpha contact word, not selected by score. Else negative.
