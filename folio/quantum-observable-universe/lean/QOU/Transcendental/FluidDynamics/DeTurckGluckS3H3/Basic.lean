/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.FluidDynamics.DeTurckGluckHelicityBound

/-!
# DeTurck–Gluck on `S³` and `H³`: the radial functions

The distances below the diameter, the derivative of the kernel in closed form, and the area of
geodesic spheres.
-/

namespace QOU.FluidDynamics.DeTurckGluck

open Real Set

/-- The distances that occur below the diameter: `(0, π)` on `S³`, `(0, ∞)` on `H³`. -/
def distances : Geometry → Set ℝ
  | .sphere => Ioo 0 π
  | .hyperbolic => Ioi 0

/-- `φ'(α)` in closed form. -/
noncomputable def kernelDeriv : Geometry → ℝ → ℝ
  | .sphere, α => (4 * π ^ 2)⁻¹ * ((sin α + (π - α) * cos α) / sin α ^ 2)
  | .hyperbolic, α => (4 * π)⁻¹ * (cosh α / sinh α ^ 2)

/-- The area of a geodesic sphere of radius `r`. -/
noncomputable def sphereArea : Geometry → ℝ → ℝ
  | .sphere, r => 4 * π * sin r ^ 2
  | .hyperbolic, r => 4 * π * sinh r ^ 2

end QOU.FluidDynamics.DeTurckGluck
