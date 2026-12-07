# Preregistration: do the g, asymmetry and pairing scales share one structural factor? (comparison, scope (a))

Written before evaluation. Inputs are numbers reported by sibling audits, not recomputed here:
- A: asymmetry missing c2*A / b_pair = 31.4 (A >= 91), 26.6 (all-A median)   [PR 12127]
- P: pairing missing factor G_needed/(eps/A) = 29.66 / 30.25 / 29.38 (bands), mean 29.76   [PR 12121 audit]
- G: g/E0 = 117 to 121 (R2) or 66.1 (R1)   [PR 12097]
Three different normalisations (b_pair, eps = b_pair*w_like/4, E0), so equality of numbers across A, P, G is not expected
unless the normalisation ratios are stated. The test is therefore only: A vs P (both are factors on the same pair edge scale).
Candidate structural integers (fixed now): dims and counts that appear in the SU(4) / octet / pair algebra:
6, 8, 10, 12, 15, 16, 20, 24, 30, 32, 36, 40 (12 values), plus none others. Hit = within 5 percent of the observed value.
Null = hit probability for a random target in [20, 40] with 12 candidates and a 10 percent window width.
Prediction: A and P are within 5.7 percent of each other, but that closeness alone does not identify a structural factor (the
list contains 30 and 32); an identification needs the normalisation ratio b_pair : eps derived, which is not available.
Result is Reading-level, nothing wired, no constant chosen by closeness.

## Addendum (before evaluation, coordinator request): Casimir-eigenvalue ratios instead of dimension matches
Candidates are all ratios C(R)/C(R') between distinct nonzero Casimir values of: SU(3) irreps 8, 10, 27 (C2 = (p^2+q^2+pq+3p+3q)/3 = 3, 6, 8)
and SU(4) spin-isospin shapes with 4C from `casimir4x` (6: [1,1] = 20; 10: [2] = 36; 4: [1] = 15; 15: [2,1,1] = 4C 32+... computed).
Trial count: all ordered pairs of the resulting 7 values (42 ratios). Targets: 26.6 to 31.4 (asymmetry), 29.76 (pairing).
Hit = within 10 percent. Prediction: no Casimir ratio reaches 26, because Casimirs of these small irreps grow quadratically in
the labels and the largest ratio is 36/3 = 12. A dimension match (dim_q(27) = 29.43) is a different object and is not a Casimir ratio.
