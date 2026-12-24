# N64 preregistration 5: backups for the point-group choice (T15)

Written 2026-12-13, before the test ran. Issue #14178, PR #14183.

**T15.** Count invariant polynomials of degree 2 and 4 on the four momentum directions, by exact
Reynolds averaging (sympy, rationals), for (A) the hypercubic group (signed permutations of four
coordinates, order 384) and (B) `S₅` on the sum-zero hyperplane of five coordinates (order 120),
plus (B') `S₅ × {±1}`, the full A₄ lattice point group.

Predictions: degree 2 has dimension 1 for all three (isotropy, matching T13/T14). Degree 4 has
dimension 2 for all three, so each breaks rotation symmetry first at `k⁴`, by one extra quartic
(A: `Σ k_μ⁴`; B: `Σ e_i⁴` over the five directions). No measured value enters.
