# Preregistration: four literature-lead tests (PR 12177, issue 12176)

Frozen before any number is computed. Order fixed by the owner thread: T1, T2, T3, T4. No threshold was chosen after seeing a result, and no test compares against a binding target. All arithmetic in mpmath; no measured value enters any Lean class. Nothing is wired.

## T1. q-Casimir of a Young shape (Jucys-Murphy content in the Hecke algebra), gaps 4, 5, 6
Object: for a shape lam with at most 4 rows (A boxes), C_q(lam) = sum over boxes b of [c(b)]_q, with [n]_q = (q^n - q^-n)/(q - q^-1) and c(b) = column - row. This is the eigenvalue of the sum of Jucys-Murphy elements of the type-A Hecke algebra H_A(q) on the shape lam (Dipper-James-Murphy), so it needs no choice of q-Casimir convention. At q = 1 it is the content sum, which `casimir4x_eq_content` (PR 12080) identifies with the SU(4) Casimir up to an A-dependent constant.
Shapes: most symmetric shape for (A, S, T) with rows (a+u, a+v, a-v, a-u), a = A/4, u = (S+T)/2, v = (T-S)/2, as in the nucleon SU(4) character table. A in {8, 12, 16, 24, 40}, S = 0, T in {0, 1, 2, 3, 4} where the shape exists.
Observable: D_q(A, T) = C_q(lam_T) - C_q(lam_0) and the ratio R(A, T) = D_q / D_1 at q = q0 = 1.10997858 (proton pin, 1.1099785827513808).
Pass/fail (all must hold for PASS, each reported):
 (i) classical limit: |D_q/D_1 - 1| < 1e-4 at q = 1 + 1e-6;
 (ii) R(A, T) >= 1 for every T >= 1 (deformation points the same way as the classical term);
 (iii) R(A, T) is nondecreasing in A at fixed T.
No size claim is made and no value is compared with an asymmetry coefficient. Lean: class `UqSU4CasimirOfYoungShape` (class only; fields: content-sum identity over a generic ordered ring, no measured value); must compile.
Stated limitation: C_q is the Jucys-Murphy central element on A strands of the Hecke algebra, not yet shown to be the U_q(su4) Casimir; the Schur-Weyl identification is the hypothesis the class carries.

## T2. One independent 3N contact (counting), gaps 1, 3
Object: for k nucleons on one site (spatially symmetric, so spin-isospin antisymmetric), V_k = Lambda^k(C^2 tensor C^2) as a rep of SU(2)_spin x SU(2)_isospin. Observable: n_k = sum over irreps of (multiplicity)^2 = number of independent rotation- and isospin-invariant contact operators at fixed k.
Prediction: (n_2, n_3, n_4, n_5, n_6) = (2, 1, 1, 0, 0). Fail otherwise. The k = 2 and k = 3 values are the literature's 2 LO NN contacts and 1 independent 3N contact; k = 4 and k >= 5 are the reviewer's own derivation.

## T3. Spin-orbit shortfall (Pieper-Wiringa Table 3), gap 7
Literature-side premise check, arithmetic only. Observable: f_i = (AV18 two-body-only splitting)/(experimental splitting) for 5He 1/2- - 3/2-, 6Li 2+ - 3+, 7Li 5/2- - 7/2-, 7Li 1/2- - 3/2-: 0.50, 0.38, 0.34, 1.06 as recorded in Part A. H0 (a constant factor 1/2): max/min over the first three <= 1.15 and mean in [0.45, 0.55]. H1 (state-dependent): max/min > 1.33. Between: inconclusive.
Model side: not evaluable unless the model exposes these four splittings; it does not (it exposes only the kappa coefficient of a lattice Dirac operator). This is stated, not forced.

## T4. Open XXZ boundary energy in the gapped regime, gap 8
Object: open XXZ chain with U_q(sl2)-symmetric boundary, H_N = -(1/2) sum_{j<N} [sx sx + sy sy + D (sz sz - 1)] + boundary term (q - q^-1)/4 (sz_1 - sz_N), D = (q + q^-1)/2, at q = q0 (D > 1, gapped). Equivalent to -sum of Temperley-Lieb generators e_j with loop weight q + q^-1 (TL = XXZ is already in Lean `QOU.Confinement.TLIsXXZChain`). E0(N) is the lowest eigenvalue, exact diagonalisation in the Sz = 0 sector (N even) for N = 4, 6, 8, 10.
Observable: d(N) = E0(N+2) - E0(N) and its convergence. Prediction (gapped chains have exponentially small finite-size corrections): d(N) converges, with |d(N+2) - d(N)| / |d(N) - d(N-2)| < 0.7 for N = 8. Pass: ratio < 0.7; fail: >= 0.7 (the conformal regime would give power-law decay, ratio near 1). Surface energy e_s = E0(N) - N e_inf / 2 where e_inf = d/2 per site from the largest N pair; report e_s(N) for N = 6, 8, 10 and its drift.
Caveat, load-bearing: no theorem yet links the Jones-Markov trace binding to the chain ground energy, so this tests only the surface-energy structure, not binding. The result cannot change any binding number.
