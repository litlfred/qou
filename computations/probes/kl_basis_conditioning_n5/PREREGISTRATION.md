# Preregistration: KL vs T basis conditioning, n=4 control and n=5, exact basis conversion (bean qou-3y4s, follow-up to PR 15936)

Written before the first run. Scope (a) only; nothing in the paper depends on it.

Fixes to the n=4 probe of PR 15936, as its FINDINGS ask for:
1. The change of basis P (C_w = sum_x q^(l(x)-l(w)) P_{x,w}(q^2) sigma_x, with P_{x,w} from `kazhdan_lusztig.kl_polynomial`; `canonical_basis_C_w` is NOT used, see the note below) and its inverse are built at 200 digits at the exact rational q = 110997858275138/10^14, and rounded once to 15 digits (float64) at the end.
2. Generators are the KL-positive elements G_i = sigma_i + q^{-1} (this is C_{s_i} for sigma^2 = (q-q^-1) sigma + 1), so words are products of KL generators, not of sigma_i. G_i is not invertible, so only positive words.
3. The comparison is of the SAME element: matrices of G_i in the T basis (rounded once from the 200-digit values) versus in the C basis (P G_i P^{-1}, rounded once). Truth is the product of the 200-digit matrices (fixed point, 10^-80 scale).

Quantities: (Q1) minimum and mean digits kept, length-40 words, 10 random words, seed 1, n=4 and n=5; entries below 1e-30 of the max entry are skipped. (Q2) number of negative entries (< -1e-40) in G_i^C and G_i^T.

Predictions, stated before running:
- P1: G_i^C has no negative entries at n=4 and n=5 (KL positivity of C_s C_w; Elias-Williamson).
- P2: T and C digits kept differ by under 1 digit on average (the 2.7-digit loss at n=4 in PR 15936 came mostly from building P in 15 digits).
- P3: C does not beat T by more than 0.5 digit at n=5.
Failing P1 would mean a bug in the construction and the probe is withdrawn. Float64 stands for 15-digit working arithmetic; this is not the Rust MPFR path.

Added before the first n=5 run, after a smoke test at n=4: with `canonical_basis_C_w` as the basis, the generators sigma_i + q^-1 have 3 negative entries in the C basis (7 variants tried, none clean), while the basis built from `kl_polynomial` as above gives 0 negative entries at n=4 and n=5. So `canonical_basis_C_w`'s normalisation does not match sigma^2 = (q-q^-1)sigma + 1 as used here; PR 15936 used it.
