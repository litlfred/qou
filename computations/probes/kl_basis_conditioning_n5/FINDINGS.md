# Findings: KL vs T basis conditioning, exact basis conversion, n=4 and n=5 (bean qou-3y4s)

Scope (a): this probe, as run, shows no conditioning advantage for the KL basis; it excludes no ingredient. Follow-up to PR 15936. Preregistration written before the runs: `PREREGISTRATION.md`.

Run: `python3 -I probe.py 4 10` and `python3 -I probe.py 5 10`; q = 110997858275138/10^14 exactly; length-40 words in the KL generators G_i = sigma_i + q^-1, 10 random words (seed 1); basis conversion at 200 digits, rounded once to float64; truth is a fixed-point product at 10^-80. Output: `probe_n4.out.txt`, `probe_n5.out.txt`.

| n | basis | digits kept, min / mean | negative entries in G_i |
|---|---|---|---|
| 4 | T | 14.95 / 14.99 | 0 |
| 4 | C | 14.41 / 14.47 | 0 |
| 5 | T | 14.96 / 14.99 | 0 |
| 5 | C | 14.46 / 14.48 | 0 |

Predictions: P1 (G_i^C nonnegative) held at n=4 and n=5. P2 (T and C differ by under 1 digit on average) held: 0.5 digit. P3 (C does not beat T by more than 0.5 digit at n=5) held; C is about 0.5 digit worse.

Reading. With the change of basis built exactly and rounded once, the 2.7-digit C-basis loss reported in PR 15936 shrinks to about 0.5 digit, and positive KL generators in the C basis keep their nonnegative entries. KL positivity gives no digit gain here: the T-basis matrices of G_i are also nonnegative, so positivity is not what separates the bases.

A defect in the earlier probe, not just in its precision: `kazhdan_lusztig.canonical_basis_C_w` does not match sigma^2 = (q-q^-1) sigma + 1. With it as the basis, sigma_i + q^-1 has 3 negative entries in the C basis at n=4 (seven normalisation variants tried, none clean). A basis built from `kl_polynomial` as C_w = sum_x q^(l(x)-l(w)) P_{x,w}(q^2) sigma_x has none. So the n=4 negative-entry count and digit loss in PR 15936 partly measured that normalisation. I have not fixed `canonical_basis_C_w` or traced its docstring convention; that is a separate change and a callers check is needed first.

Caveats: float64 stands for 15-digit arithmetic and is not the Rust MPFR path; only positive words, because G_i is not invertible; 10 words per cell; n=6 not run. Bean qou-3y4s stays open.
