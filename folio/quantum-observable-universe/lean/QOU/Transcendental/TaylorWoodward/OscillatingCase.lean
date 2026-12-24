/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OscillatingCase.OscillatingCase

/-!
# Taylor and Woodward, Theorem 9.0.6 (a)

The spins `k j_ab` on the edges of a tetrahedron are taken at `q = exp (π / r(k))`, `r(k) = k (r - 2) + 2`. If the
hyperbolic tetrahedron `τ` with the edge lengths `2π j_ab / (r - 2)` has positive volume, the `6j` symbol is
asymptotic to `2π cos (φ + π / 4) / (r(k)^(3/2) |det|^(1/4))`, where `φ = r(k) / (2π) (∑ θ l - 2 Vol)` for the
tetrahedron with the shifted edge lengths `2π (k j_ab + 1/2) / r(k)` and its exterior dihedral angles `θ`
(`oscillating_case`).

The paper prints `+ 2 Vol` in the phase. With exterior angles Schläfli's formula is `2 dVol = ∑ l dθ`, so only the
minus sign gives a phase whose derivative in `l` is the angle.

Cited result: arxiv-math-0305113v3#theorem:9.0.6 (part; missing: (b) flat tetrahedra; (d) to (g) are in
`SingleTermCases`)
-- Ref: [arxiv-math-0305113v3] Taylor, Woodward, Theorem 9.0.6 (a)
-/
