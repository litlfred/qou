/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TetrahedronPoints.ExistsPoints

/-!
# Tetrahedra with given edge lengths

Every point of `tetDom` is the list of the distances of four points of hyperbolic space (`exists_points`), and four
points with a Gram determinant that is not zero give a point of `tetDom` (`edges_mem`). The volume of their
tetrahedron is `gvol` (`vol_points`).
-/
