# Preregistration: facet-as-capacitor (issue 12162), committed before any run

Owner idea (2026-12-05): a shared tetrahedral facet is a parallel-plate capacitor, area A_f, gap delta (sub-Planck), transfer across the gap.
Literature (read first, not re-verified online this session): Hirani 2003 thesis, Desbrun-Kanso-Tong 2005 (DEC: Hodge star on 2-forms = facet area / dual-edge length = capacitance C = eps*A/l between circumcentres); Bossavit (Whitney forms, electrostatics); Klein-Randic 1993 (effective resistance); Rayleigh monotonicity. Corpus: Tait weight audit (negative at real q), spectral-duality, K6 network, edge-share R3/R4 (PRs 12136, 12151), Stokes walk (PR 12113), forward-only (PR 12145).

Declared scope: (a) numerical / (b) algebraic. No empirical input, no fitting, nothing wired. delta is NOT given a value; every test below is delta-independent.

Assertions, with the criterion that would falsify each:
G1 Geometry (b): regular tet-oct facet capacitance C_to = eps*a/sqrt2, regular tet-tet (mirror) C_tt = 3 eps*a/(2 sqrt2); C_to/C_tt = 2/3 exactly. Falsified by any other exact value.
G2 delta-independence: ratios of facet capacitances at one gap are gap-independent. (trivial; stated so no test can be tuned by delta.)
E1 Evenness (b): facet energy Q^2/2C and C V^2/2 are even under transfer reversal Q -> -Q, so a pure capacitor contact term cannot force forward-only. Falsified if the energy has an odd term.
S1 Ensemble dichotomy (b): clamped potential V: energy per facet independent of the other facets (share 1 for every t); clamped charge Q: share 1/t. R3 = 1/t is the clamped-charge case; R4 = min(1, 2/t) must lie between, and equals clamped-V below saturation and clamped-Q above (same shape as the production port cap min(1,3/deg)). Reading, not derivation.
S2 Stokes closure vs linear network (a): for a triangle of three equal facet capacitors, a linear network predicts the closing edge carries share (C)/(C + C/2) = 2/3 of lone-edge transfer. Observed (PR 12113): closing/z = 0.99322 (sigma), 0.97628 (sigma^-1). Prediction: the network model FAILS S2 (off by >30 %); the Markov walk behaves as clamped potential.
S3 Operator insertion (a/b): sigma^-1 = sigma - h*1 (Hecke) gives share(sigma^-1) = share(sigma) - h exactly (h = q - 1/q at q0). Check to 1e-9 with PR 12113 numbers. Reading: the smoothing '1' enters as an additive offset (a series/voltage shift), not a multiplicative C or R change.
S4 Post hoc, flagged as such: ratio of closure deficits (1-0.976283)/(1-0.993219) compared with (z/(z-h))^k for k=1..4 (4 trials, +-3 % window, chance about 1.0 hits). Not a rule.
T1 Tait-weight sign (b, from existing audit): real-q Potts weight -q^s[2] < 0, so a positive capacitance C needs q = i (d=0) or a different identification. Restated, not re-derived.

Not tested: ILP forward-only cost directly (needs PR 12145 code), Coulomb, delta value.
