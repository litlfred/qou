import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Tactic.LinearCombination

/-!
# `DSSSingularSet`: `profile_bound_eq`

One step of `QOU.Transcendental.FluidDynamics.DSSSingularSet`; the overview is in that file.

Archimedean step: T3 profile_bound_eq
-/

namespace QOU.FluidDynamics.DSSSingularSet

open Filter Topology Set

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- With `r = √(T - t)` and the Leray profile value `V = r u` at `r⁻¹ y`, the bound
`(1 + |·|²)|V|²` of the profile is the scale-critical quantity of `u`. -/
theorem profile_bound_eq (r : ℝ) (hr : 0 < r) (y : E) (v : F) :
    (1 + ‖r⁻¹ • y‖ ^ 2) * ‖r • v‖ ^ 2 = (‖y‖ ^ 2 + r ^ 2) * ‖v‖ ^ 2 := by
  rw [norm_smul, norm_smul, Real.norm_of_nonneg hr.le, Real.norm_of_nonneg (inv_pos.2 hr).le]
  have : r * r⁻¹ = 1 := mul_inv_cancel₀ hr.ne'
  linear_combination (‖y‖ ^ 2 * ‖v‖ ^ 2 * (r * r⁻¹ + 1)) * this

end QOU.FluidDynamics.DSSSingularSet
