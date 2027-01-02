/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Exp

/-!
# The viscous shear flow converges to its initial value as the viscosity vanishes

Archimedean step: T3 `viscous_mode_tendsto` (continuity of the exponential)
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.RoughShear

/-- At a fixed time each mode `exp(-ν w² t) a` of the viscous shear flow tends to its initial
value as the viscosity `ν` tends to `0`. -/
theorem viscous_mode_tendsto (w t a : ℝ) :
    Filter.Tendsto (fun ν : ℝ => Real.exp (-(ν * w ^ 2 * t)) * a) (nhds 0) (nhds a) := by
  have : Continuous fun ν : ℝ => Real.exp (-(ν * w ^ 2 * t)) * a := by fun_prop
  simpa using this.tendsto 0

end QOU.FluidDynamics.RoughShear
