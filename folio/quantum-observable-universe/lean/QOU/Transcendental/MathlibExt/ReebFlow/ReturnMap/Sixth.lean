import QOU.Transcendental.MathlibExt.ReebFlow.ReturnMap.LiftMemWindow

/-!
# ReturnMap, step 2 of 7: `sixth`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.ReturnMap.LiftMemWindow`.

Archimedean step: T3 sixth
-/

set_option autoImplicit false

open Set Complex Topology MeasureTheory

open scoped ContDiff ComplexConjugate

noncomputable section

namespace MathlibExt.SliceFlow

open MathlibExt.BoxIsotopy MathlibExt.ReebSphere MathlibExt.ReebSphere.Perturbation MathlibExt.LipschitzFlow

/-- The point `θ` of a turn with `cos θ > 1/2` is in the first or the last sixth. -/
theorem sixth {θ : ℝ} (h : 1 / 2 < Real.cos θ) :
    θ ≤ Real.pi / 3 ∨ Real.pi ≤ θ := by
  by_contra hn
  rw [not_or, not_le, not_le] at hn
  have := Real.cos_le_cos_of_nonneg_of_le_pi (by positivity) hn.2.le hn.1.le
  rw [Real.cos_pi_div_three] at this
  linarith

end MathlibExt.SliceFlow

end
