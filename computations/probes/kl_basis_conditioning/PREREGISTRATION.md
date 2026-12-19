# Preregistration: KL (C_w) vs T_w basis conditioning (bean qou-3y4s, issue #10379)

Written before the first run. Scope (a): measures digits lost in a 15-digit evaluation, no change to any result.

Setup: right regular representation of H_n(q), n=4,5, sigma^2 = h sigma + 1, h = q - 1/q, at q = 1.10997858275138 (proton pin, real q > 0). Word products of length L in the generators, evaluated in working precision mp.dps=15 against a truth at mp.dps=80, in the T_w basis and in the C_w basis (change of basis P from computations/kazhdan_lusztig.py canonical_basis_C_w). Digits lost = -log10 of max relative entrywise error over entries of truth magnitude above 1e-30 of the max entry.

Q1: positive words (sigma_i only). Q2: mixed words (sigma_i and sigma_i^-1 = sigma_i - h). Q3: sign pattern of the C-basis generator matrices.
Prediction (from the bean): C basis loses fewer digits on Q1 only if the generators have non-negative entries; on Q2 no advantage, since sigma^-1 is not KL-positive. Falsified if the C basis loses fewer digits on Q2 at both n.
Limits: mp.dps=15 emulates double precision rounding but not MPFR's engine; this is not a test of hecke-engine's Rust MPFR paths.
