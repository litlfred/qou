# Preregistration: which term carries the heavy (A >= 65) asymmetry A-shape error

Written and committed before any new residual is computed. Scope (a), diagnostic, nothing wired, no Lean class, no empirical input in any
derivation (AME2020 is the comparison boundary only). mpmath, set_compute_dps(30), no float64 arithmetic.
Builds on: PR 12236 (model asymmetry coefficient 0.54 of AME), PR 12273 (ladder lifts the captured AME curvature share 0.28 -> 0.66),
PR 12314 (discrete FCC band 4.79 vs continuum 11.67 MeV), PR 12323 (asymmetry thread, surface sign), PR 11819 (heavy Coulomb site sum),
`docs/audits/2026-12-05-binding-error-budget.md`, `2026-12-05-asymmetry-shortfall-ladder-and-shape.md`.

## Literature first (context only; no literature number enters a computation)
Weizsacker 1935 / Bethe-Bacher 1936 (a_A (N-Z)^2/A); Wigner 1937, Franzini-Radicati 1963 (SU(4), T(T+1)); Myers-Swiatecki 1966 and
Jensen-Hansen-Jonson 1984 (a_A(A) = a_V/(1 + k A^(-1/3)), surface symmetry); Danielewicz-Lee 2009 (volume/surface split, k ~ 2-3 from AME);
Weyl 1911 / Baltes-Hilf (Dirichlet level law, N(E) = V k^3/6 pi^2 - S k^2/16 pi). Library grep for "symmetry energy" and "Weyl" is recorded in the report.

## Data
Rows: `computations/probes/binding_error_budget/rows_cache.json` (per-nucleus edge_unc, face, tet, hinge, corpus Cc); strong part S = edge_unc/2 + face + tet + hinge
(production share 1/2). Odd A, A >= 16, chains with >= 4 members, free-linear fit in T_z=(N-Z)/2, c2*A per chain, median per band
(16-40, 41-90, 91-150, 151-250) and for A >= 65. AME strong part = B_AME + C_corpus (the corpus Coulomb column, said everywhere).
Ladder: production `binding_pauli_ladder`, a_kin = eps_F/3 (eps_F from FCC network radius), shift -4 a_kin in c2*A.

## Trials (fixed now)
* D1 Per-term c2*A vs A: edge/2, face, tet, hinge, strong total, ladder, Coulomb (-C), against AME strong. Which term's c2*A trend with A departs from AME's.
* D2 Same at fixed T_z via cusp: |T_z| coefficient per term on straddling chains (A <= 80).
* D3 Coulomb radius: recompute the Coulomb T_z^2 curvature with cell c = q0^2 (production), 1, and the FCC packing 0.829 (corpus-cited; no fit); report the change in
  c2*A of the AME strong part and of the leftover. Also the A-dependent cell c(A) from the site-sum probe if it reproduces at A >= 65 (otherwise state not done).
* D4 Derived symmetry-surface shape: Dirichlet and Neumann Weyl level laws for a gas of n and p (g = 2) in an FCC-density ball (density rho = sqrt2/d^3, d = (3/2) lambda_pi,
  the same density as the ladder); exact finite-A ratio g(A) = a_sym(A)/a_sym(inf) from E(N,Z) second difference, no free parameter. Candidate extra curvature
  delta_c2A(A) = -4 a_kin (g(A) - 1). Scored against the post-ladder leftover per band; sign and size only, nothing tuned.

## Predictions (before running)
* P1 The model's falling c2*A with A (-44, -30, -13, -16) comes from the cells (face + tet + hinge); edge weights and Coulomb carry < 15 % of the A-trend.
* P2 Coulomb radius change (q0^2 -> 0.829) moves the heavy leftover by < 20 % of its size (|shift| < 8 MeV of ~ -38): Coulomb is not the main carrier.
* P3 The model's |T_z| cusp comes mostly from the cells and the edge-weight difference, not Coulomb; Coulomb cusp coefficient < 10 % of the model's.
* P4 Dirichlet Weyl g(A) < 1 and falls with decreasing A, so delta_c2A has the WRONG sign for closure (reduces curvature), Neumann the right sign; sign of the BC is not derived
  here, so the result is a bracket, not a closure. Neither closes the heavy leftover to within 30 % in every band >= 91 (criterion for closure).
* P5 No derived symmetry-surface term closes the A >= 65 leftover; the leftover saturates (as measured in PR 12273) while any Weyl surface form grows as A^(-1/3).

## Reporting
Failures first. Say which Coulomb column and which a_kin. A bracket is reported as a bracket. Nothing selected by closeness.
