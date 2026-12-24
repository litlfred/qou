/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LightCone.EqOfSmulVec

/-!
# Segments of hyperbolic space in the light cone

The point `p` of the half-space is the vector `coneVec p` of the light cone, and `cosh (dist p q)` is the product of
`coneVec p` and `coneVec q` (`bil_vec`). A point lies between `x` and `y` exactly when its vector is a combination of
`coneVec x` and `coneVec y` with nonnegative coefficients (`between_of_comb`, `comb_of_between`).
-/
