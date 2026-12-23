import QOU.Transcendental.MathlibExt.ReebFlow.ReturnMap.Sixth

/-!
# ReturnMap, step 3 of 7: `lift_mem_disc`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.ReturnMap.LiftMemWindow`.

Archimedean step: T3 lift_mem_disc
-/

set_option autoImplicit false

open Set Complex Topology MeasureTheory

open scoped ContDiff ComplexConjugate

noncomputable section

namespace MathlibExt.SliceFlow

open MathlibExt.BoxIsotopy MathlibExt.ReebSphere MathlibExt.ReebSphere.Perturbation MathlibExt.LipschitzFlow

theorem lift_mem_disc {θ : ℝ} {Z : ℂ} (h : ‖Z‖ ≤ 1 / 2) :
    Perturbation.lift θ Z ∈ disc ↔ Real.sin θ = 0 ∧ 0 < Real.cos θ := by
  have hs : 0 < √(1 - normSq Z) := Real.sqrt_pos.2 (pos_of_le h)
  rw [disc, mem_setOf_eq, and_iff_right (lift_mem h)]
  simp only [Perturbation.lift, re_ofReal_mul, im_ofReal_mul,
    exp_ofReal_mul_I_re, exp_ofReal_mul_I_im, mul_eq_zero, hs.ne', false_or, mul_pos_iff_of_pos_left hs]

end MathlibExt.SliceFlow

end
