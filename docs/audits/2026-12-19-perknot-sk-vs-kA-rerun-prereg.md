# Preregistration: perknot additive S(K) vs k(A) re-run (bean qou-3x8x)

Written before the re-run. Prediction: the PRUNE verdict holds (best real Spearman minus best junk below 0.25, from the bean's fresh figures 0.80 vs 0.63, margin 0.17), mu_ext order 4He/T/D/3He, spread about 59.12. Falsified if the margin reaches 0.25 or the order differs. The 4He target of 290 is not judged here.

## Result (bean qou-3x8x, run 2026-12-19, mpmath 1.3.0, proton pin)
Prediction confirmed. mu_ext order 4He/T/D/3He, spread 59.12. Best real S/(A m_e) Spearman 0.80 vs best junk JUNK:A 0.632, margin 0.168 < 0.25, verdict PRUNE (scope (a)). The committed witness's data fields are identical to the fresh run (only environment, hash and timestamp differ), so it is not regenerated: this container lacks clarabel, pyhecke_native and scipy, and re-committing would weaken its provenance record.
The producer crashed at print time on main (mpf in `:.2f` format strings, not a computation error). Fixed in this PR with `mp.nstr`, and the `float(` display casts removed.
Not judged: whether the 4He target 290 is right (separate question in the bean).
Stale prose remaining in the producer output: "any real puts D at rank 2 (as mu_ext)" now prints True although mu_ext has D at rank 3; the label hardcodes the old rank.
