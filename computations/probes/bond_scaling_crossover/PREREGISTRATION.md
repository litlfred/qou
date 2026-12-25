# Preregistration: one crossover plus one A^(1/3) surface factor across bond-scaling series (2026-12-12)

Scope (a): diagnostic. Nothing is wired, no Conditional row, no Lean class. No measured value enters a derivation;
AME2020-derived series (pairing bins, asymmetry demand) are comparison data only.
Owner request (2026-12-12): "look at other parts of corpus with bonds changing scaling after GB confinement level ...
scaling falloff of A^1/3 or so".

## Reading of "GB confinement level" (stated, not asked)
In the corpus "GB" is the Gröbner–Shirshov depth, and the confinement level is the minimum filtration level at which a
braid word's trace lies (`ConfinementLevel`, `def:confinement-level`). The bond-count audit
(docs/audits/2026-12-07-bond-count-extensivity.md §6) puts the scaling change at the block structure: all pairs inside a
block of at most k strands (A ≤ 4: K4 tetrahedron, C(A,2) bonds) against bounded coordination beyond it (|E| ~ zA/2).
I use that: the crossover is the A at which C(A,2) bonds stop being available and the bond count turns linear.

## Series (all committed data; none produced here)
- B: bond count |E(A)| of the first A sites of `build_fcc_shell_ordering` (exact integers, A = 2..300).
- C: Coulomb effective radius constant c_eff(A), point-charge arm P, d = 3/2 lambda (docs/audits/2026-12-05-bond-length-cell-from-fixed-d.md table; A = 3,4,7,12,16,24,40,60,200,500,1000); limit c_fcc = 0.829004185710.
- P: pairing strength c(A) = G_needed*A/eps in bins, variant V1_real_k of `pairing_strand_scale/shellsmooth.witness.json`; value of a bin = mean of its N and Z entries; bin abscissa = geometric mean of its edges (declared convention).
- G: all-pairs coupling demand g_needed/E0 and G = g*A at A = 28, 65, 120, 200 (`two_coupling_scale_g/result.json`, T1).

## Predictions (fixed before the run)
Not blind: I had read the audit tables for C, G and the g_bond table before writing these, so sign predictions
below are expectations, not discoveries. The cross-series fits and spreads were not computed beforehand.
- P1 (crossover). First A with |E(A)| < C(A,2) is 5. The window log-slope lambda(A) = ln(E(2A)/E(A))/ln 2 is 2 at A = 2
  (E(4)=6 vs E(2)=1 gives 2.58) and non-increasing for A >= 8; lambda over [128,256] lies in [1.02, 1.25].
- P2 (surface exponent). Fit |E| = 6A - s A^p over 20 <= A <= 300 (two parameters, exact least squares in s, scan p on a
  0.01 grid): p in [0.60, 0.72].
- P3 (Coulomb falloff). log-log slope of (c_eff - c_fcc) against A over A = 24..1000 lies in [-0.45, -0.25] (a plain
  A^(-1/3) skin).
- P4 (shared surface law). Fit each series y = a (1 + k A^(-1/3)), a and k free per series. Pass for unification needs
  all three k of the same sign, k_max/k_min <= 2, and a shared-k profile fit with max relative residual <= 10 % in each
  series. Expectation: fails (pairing is non-monotone, rising then falling; G falls faster with A than any 1 + k A^(-1/3) can).
- P5 (g_bond as the common factor). Spread (max/min) of G_needed/g_bond(A) and of c(A)/g_bond(A) over their points is
  <= 1.3 for each. Expectation: fails.
- P6 (the analytic bound). For any k > 0 the ratio y(28)/y(200) of 1 + k A^(-1/3) is below (200/28)^(1/3) = 1.926;
  G's measured ratio is 85.44/32.27 = 2.65. So no positive-k A^(-1/3) factor fits g_needed. Checked by arithmetic.

## Free choices counted
Amplitudes: 3 (per series). Shared k: 1. Conventions: pairing bin abscissa (geometric mean), arm P for C, c_fcc from the
audit. Search over exponents p: one grid, reported whole. No other trial is scored.

## Falsifiers
Every failed prediction is reported. If P4 passes, the pairing, asymmetry and Coulomb A-shapes share one surface
factor on this data; that would be a Reading only (no Lean class, no derivation of k).
