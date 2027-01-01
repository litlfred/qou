# Preregistration: contact-graph symmetry term (written before any run, 2026-12-29)

**Identity used (proved, sorry-free):** `QOU.Nuclear.SymmetrisedBondSum.symmetrised_bond_sum'`.
Averaged over strand relabellings, a bond sum on an edge set `E` equals
`2|E|/(n(n−1))` times the complete-graph exchange sum `Σ_{i<j} P_ij`, which acts on isospin
`T` by `T(T+1) + n(n−4)/4` (Jucys–Murphy). For a contact graph of degree `k`, `2|E| = kA`, so the
coefficient of `T(T+1)` is `g·k/(A−1)`, where `g` is the energy of one bond's isospin exchange.

**Inputs, and each is a CHOICE, not a derived result:**
- the averaging over relabellings (a mean-field reading of the nuclear state);
- the contact graph: bounded degree, `k = 12` (the corpus's FCC placement);
- the bond energy `g = κ = 2α ln q₀ = 0.7814 MeV` (the corpus's per-crossing twist coefficient);
- the sign: exchange-symmetric pairs cost energy.

**Prediction to compute:** `a_pred` in `a·(N−Z)²/A`, using `T(T+1) ≈ (N−Z)²/4` at large A,
so `a_pred = g·k/4` (A ≫ 1).

**Comparison (cited, not fitted):** the classical liquid-drop symmetry coefficient
`a_A ≈ 23 MeV` (the SEMF value the corpus already uses).

**Pass criterion, fixed now:** `a_pred` within a factor 2 of 23 MeV (11.5–46 MeV). Otherwise the
result is a scope-(a) negative: this choice of inputs, alone, does not give the size. Nothing is
wired either way, and no input is adjusted after the run.
