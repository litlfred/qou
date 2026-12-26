/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatCase.FlatCase

/-!
# Taylor and Woodward, Theorem 9.0.6 (b)

The spins `k j_ab` on the edges of a tetrahedron are taken at `q = exp (π / r(k))`, `r(k) = k (r - 2) + 2`. If the
determinant of `(-cosh l_ab)`, `l_ab = 2π j_ab / (r - 2)`, vanishes and no face has zero area, the `6j` symbol is
asymptotic to `π^(4/3) 2^(2/3) 3^(-2/3) / Γ(2/3) * cos (k ∑ θ_ab j_ab) / (r(k)^(4/3) (∏ det_abc)^(1/12))`, where `θ_ab` are
the exterior dihedral angles and `det_abc` the determinants of the four faces (`flat_case`).

The proof passes through the turning point of the recurrence along one edge, where the solution is an Airy function.
The Airy asymptotics are proved here from the integral, without citing a uniform expansion.

The paper prints `3^(-1/3)` in place of `3^(-2/3)`; the correct constant is the one in `Ai(0)`. The other cases are in
`OscillatingCase` and `SingleTermCases`, and the whole theorem is in `HyperbolicAsymptotics`.
-- Ref: [arxiv-math-0305113v3] Taylor, Woodward, Theorem 9.0.6 (b)
-/
