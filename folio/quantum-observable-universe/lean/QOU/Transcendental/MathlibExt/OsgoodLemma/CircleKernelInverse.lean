/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.OsgoodLemma.Defs

/-!
# Off the circle, `θ ↦ γ(θ) - z` is invertible in the algebra of continuous functions, with the pointwise inverse

Archimedean step: T3 `circleKernel_inverse`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex

/-- Off the circle, `θ ↦ γ(θ) - z` is invertible in the algebra of continuous functions, with the pointwise inverse. -/
theorem circleKernel_inverse {c z : ℂ} {r : ℝ} (hz : z ∈ ball c r) :
    IsUnit (circleKernel c r - algebraMap ℂ _ z) ∧
    ∀ θ, Ring.inverse (circleKernel c r - algebraMap ℂ C(CircleParam, ℂ) z) θ = (circleMap c r θ - z)⁻¹ := by
  have hne : ∀ θ : CircleParam, (circleKernel c r - algebraMap ℂ C(CircleParam, ℂ) z) θ ≠ 0 := fun θ =>
    sub_ne_zero.2 (circleMap_ne_mem_ball hz θ)
  have hu : IsUnit (circleKernel c r - algebraMap ℂ C(CircleParam, ℂ) z) := ContinuousMap.isUnit_iff_forall_ne_zero _ |>.2 hne
  refine ⟨hu, fun θ => ?_⟩
  have h := congrArg (fun f : C(CircleParam, ℂ) => f θ) (Ring.mul_inverse_cancel _ hu)
  simp only [ContinuousMap.mul_apply, ContinuousMap.one_apply] at h
  exact eq_inv_of_mul_eq_one_right h

end Complex
