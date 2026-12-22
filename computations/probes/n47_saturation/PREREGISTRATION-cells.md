# Preregistration 2: does the full production cell energy saturate? (N47, 2026-12-20)

Owner, 2026-12-20 13:09Z: "Y" to "The next test would put that full cell energy as a function of d against the same Pauli pressure. Shall I preregister that?" Thread "Close the nuclear named-choice gaps". Scope (a): a comparison probe, nothing wired, no row changes. Measured values enter only as labelled calibration inputs (Cal_π, nucleon mass).

Follows `PREREGISTRATION.md` and `RESULTS.md` in this directory: with the pair bond alone, the stationary point x* = d*/a = 2.725 is a barrier (minimum needs x* < φ, bound needs x* < 1).

## The production cell energy
`computations/tetrahedral_3d_simplicial_binding.py` (`TetrahedralSimplicialEvaluator.evaluate`) counts, on the FCC complex with the three-strand port caps min(1, 3/deg):
bonds (pn weight b_pair, like weight b_like), mixed faces (w_face = b_pair ρ), 2p2n tetrahedra (w_tet = b_pair ρ²) and hinges (w_hinge = b_pair ρ² η). None of these depends on a spacing: production fixes d by N47.

**Bulk weights (fixed method).** For N = Z nuclides at A = 40, 100 and the largest A = 2Z the evaluator builds within 10 minutes, the per-nucleon strong weight of each cell class, in units of b_pair: S_bond, S_face, S_tet, S_hinge, S = their sum. The largest A is the bulk proxy; the others show the trend.

## Two readings of "as a function of d" (fixed now)
The production cells carry no d-dependence, so a profile must be supplied. Both readings normalise every cell at the stationary spacing, as in probe 1 (cell weight = production weight at d*). With g(x) = e^{−x}/x the pair Yukawa profile, x = d/a:

- **Reading A (common profile):** every cell scales like the bond, weight × g(x)/g(x*).
- **Reading B (product of bonds):** a cell with m bonds scales as (g(x)/g(x*))^m: bond m = 1, face m = 3, tetrahedron m = 6, hinge m = 11 (two tetrahedra sharing one edge: 6 + 6 − 1 bonds).

e(x) = T(a)/x² − b_pair Σ_c S_c (g(x)/g(x*))^{m_c}, with T(a) = 189.12 MeV from probe 1, and x* defined self-consistently by e′(x*) = 0.

**Amendment, before any code or run (13:25Z):** the first push of this file said hinge m = 9; two tetrahedra sharing one edge have 6 + 6 − 1 = 11 bonds. Corrected to 11; nothing else changed.

## Predictions (each can fail)
- **C1 (exact, reading A):** for every S > 0, the stationary point is a minimum iff x* < φ and bound iff x* < 1; only x* moves with S (x³ + x² = 2T(a)/(S b_pair)). Checked symbolically.
- **C2 (reading A, the test):** with the production bulk S, x* > φ, so the full cell does **not** saturate under A. Fails if x* < φ.
- **C3 (reading B):** e has a local minimum in 0.5 < x < 6, and it is bound (e < 0). Fails if either is false.
- **C4 (reading B, the N47 question):** if C3 holds, the minimum lies in 2.5 ≤ x ≤ 3.5 (near N47's d = 3a, away from the mode reading 2a). Fails otherwise; not scored if C3 fails.

## Arithmetic
Exact where the model is algebraic (sympy, rationals). Reading B is transcendental in x: roots of e′ are bracketed by sign changes at rational points, with every sign certified at 50 digits. No float64, no fitted parameter.

## Not tested
A repulsion other than the Pauli kinetic term, finite-size, Coulomb and asymmetry terms. Whatever C2–C4 give, no premise is adopted without an owner card.
