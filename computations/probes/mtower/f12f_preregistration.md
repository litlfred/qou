# F12f pre-registration: the mirror test for the tower's sign

Written 2026-12-01, before computing. The owner answered "Go" after the F12e sign card, whose
recommended option was this test. Question carried from F12e part 3 (merged in #10554): does
braiding with R⁻¹ instead of R, i.e. evaluating the tower on the mirror words, flip the tower
functional's sign? That is, is the S vs D choice the same datum as R vs R⁻¹?

Fixed now:
- Mirror map, letterwise: a Hecke letter cσ + d = aσ + bσ⁻¹ goes to aσ⁻¹ + bσ, i.e.
  (c, d) ↦ (c, −c·h − d). It sends σ ↔ σ⁻¹ and fixes (σ + σ⁻¹)/2.
- Words: F2c's WP, WN, WG and the γγ bond V(s)³ (via F11b's link chart), plus their mirrors.
- Functional: F10k's S = Σ_{k=1..K} w_k (f(x_k) − f(1)), with x_k = 1/R̂_k, w_k = τ(P_k),
  f = h·ln E. D = −S. Per-bond binding b(Y) = S(Y) − S(bond.Y), as in F11b.
- K = 1..4 (the F11 range).

Decision rule:
- If S(mirror word) = D(word) = −S(word) for every piece, to 1e-30: "R vs R⁻¹ IS the sign
  datum", DERIVED as an identity.
- If the binding signs b flip under the mirror for all four pieces, but S is not exactly −S:
  "sign-equivalent at the binding level", reported with magnitudes.
- Otherwise: REFUTED. The mirror does not reproduce D.
- Report every number. Choose nothing by it.
