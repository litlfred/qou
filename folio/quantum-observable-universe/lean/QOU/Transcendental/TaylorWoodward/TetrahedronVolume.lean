/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TetrahedronVolume.VolTet

/-!
# The volume of a hyperbolic tetrahedron as a Gaussian integral

A tetrahedron is the smallest set that contains the four vertices and every point between two of its points.
Its rays form the cone over the vectors of the vertices, up to the boundary, so its volume is
`2 √(-det G) ∫ exp (-∑ G i j s_i s_j)` over the positive orthant, where `G i j = cosh (dist (p i) (p j))`
(`vol_tet`).
-/
