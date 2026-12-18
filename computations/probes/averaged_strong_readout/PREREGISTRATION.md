# Averaged (weight-space trace) strong readout, preregistration

Written 2026-12-14 ~10:05Z, before any number below was computed. Thread "Find SM Conditional rows
now tractable"; owner (09:40Z): *"Do averaged readout. How does compute change? Make sure to use
appropriate weight like with weak vertex from cables/strands"*. Diagnostic only: production is not
changed, nothing is wired or scored. AME enters the comparison column only.

## Why
Production `TetrahedralSimplicialEvaluator.evaluate(Z, N)` scores ONE arrangement: protons on the
first Z sites of `p_order = p_pref + n_pref`. That is a diagonal matrix element, not a weight-space
trace, so `equivariantReadout_strongChargeSymmetric` does not apply and the mirror rule
(min(Z, N) protons) is Conditional on `StrongChargeSymmetric`. A weight-space trace replaces the
one arrangement by a weighted average over all C(A, Z) arrangements of Z protons on the A sites.

## Rule (fixed now)
Same complex, cells, caps and weights as `evaluate` (edges b_like + (b_pn - b_like)[unlike],
faces w_face [1 or 2 protons], tetrahedra w_tet [exactly 2], hinges w_hinge [2 and 2]). Each
cell indicator is replaced by its probability under a measure mu on arrangements c (binary words
over the sites in `p_order` order with Z protons):

* arm U (uniform): mu(c) = 1 / C(A, Z). Classical (q = 1) weight-space trace.
* arm Q- (strand weight, primary): mu(c) = q^(-2 inv(c)) / [A choose Z]_{q^-2}, with
  inv(c) = #{i < j : c_i = n, c_j = p} in `p_order`. This is the coset (divided-power) restriction
  of the Poincare/Mallows weight q^(2 l(v)) / [A]_{q^2}! of the q-symmetriser, the same strand weight
  as the braided-averaging rule (`braided_averaging/PREREGISTRATION.md`), oriented so that the
  production arrangement (inv = 0) has the largest weight.
* arm Q+ (orientation check): q^(+2 inv(c)) / [A choose Z]_{q^2}.
* The one-sided weak-vertex (Gibbs) weight per strand, (1 +- o)/2 for p / n with o = tanh(ln q)
  (`gibbs_vertex_average`), is the same for every arrangement of a fixed (Z, N), so it cancels in
  the normalised average. It is recorded, not applied.
* Coulomb stays the production E_C (placement at Z), so only the strong part changes.

## Scope
Arm U: every nuclide of `mass-table-comprehensive.witness.json` with B_pred and A >= 2 (exact
hypergeometric probabilities). Arms Q-/Q+: mirror pairs with A in {3, 7, 11, 13, 15, 17, 23, 27, 39, 41}
and the N = Z nuclides A <= 40 (dynamic programme over sites, mpmath).

## Checks and predictions (stated before computing)
C0. A delta measure on the production arrangement reproduces evaluate()["b_strong_MeV"] to 1e-20.
P1. Arm U is exactly mirror symmetric: S_U(Z, N) = S_U(N, Z) to 1e-25.
P2. Arm U lowers the strong part relative to production at every A >= 4 (production's sublattice
    placement is not a typical arrangement); median shift several percent.
P3. Arm Q- lies between U and production, close to production (|S_Q- - S_prod| / S_prod < 2 % median),
    and is NOT exactly mirror symmetric; report max |S(Z,N) - S(N,Z)|.
P4. Arm U worsens the median binding error against AME (M4) relative to production with mirror rule.
Falsifier for "averaging is a viable derived replacement": P4 holds by more than 5 percentage points.

## Labels
Any variant after the first run is labelled post hoc.
