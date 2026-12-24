# Preregistration: FCC edge deficit of hyperbolic q-cells of edge 2 ln q

Date: 2026-12-03. Issue #11074. Written before the probe runs.

## Setup (reading, not derived)

Taylor–Woodward §9 (arXiv:math/0305113, context only) gives hyperbolic edge lengths (2kj + 1)·ln q at real q. At a
single spin-½ edge this reads ℓ = 2 ln q. Build the regular hyperbolic tetrahedron T and octahedron O with edge ℓ
(curvature −1), and the deficit around one edge of the tetrahedral-octahedral (FCC) honeycomb:

  δ(q) = 2π − 2θ_T(q) − 2θ_O(q).

Everything is computed from q₀ alone (proton pin, `q_parameter.Q_50_DIGIT_STR`), mpmath 50 dps, no measured value.
Dihedral angles are computed from Minkowski face normals of explicit vertex sets, so the tetrahedron closed form is an
independent check.

## Predictions

- P1. θ_T from the construction equals arccos([2]_{q²}/(2[3]_q)) to 1e-40.
- P2. At q = 1 + 1e-20 both angles equal their flat values (70.5288°, 109.4712°) to 1e-15, and δ → 0.
- P3. δ(q₀) > 0: hyperbolic cells are thinner, so the edge does not close.
- P4. δ(q) / ℓ² tends to a finite nonzero constant as q → 1 (deficit is second order in the edge).
- P5. δ(q₀) lies in (0.1°, 2°).
- P6. No quantity among δ, δ/ℓ², 2π/(2π − δ), 1/(2 ln q₀) equals q₀² = 1.2321 to within 1%. A match would be
  reported as a coincidence to examine, not a derivation.
