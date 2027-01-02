import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.AngularForm.Dot4SelfNe
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.AngularForm.Dot4MulDet4

/-!
# The angular form of `ℝ⁴`: `dang_closed`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.AngularForm`.

Archimedean step: T2 `dang_closed`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.S3

/-- **The angular form is closed.** The parameters are `1, 2, 3, 4`; `zᵢ` are the first derivatives and `zᵢⱼ` the second ones. -/
lemma dang_closed {z : E4} (h : z ≠ 0) (z₁ z₂ z₃ z₄ z₁₂ z₁₃ z₁₄ z₂₃ z₂₄ z₃₄ : E4) :
    dang z z₂ z₃ z₄ z₁ z₁₂ z₁₃ z₁₄ - dang z z₁ z₃ z₄ z₂ z₁₂ z₂₃ z₂₄ + dang z z₁ z₂ z₄ z₃ z₁₃ z₂₃ z₃₄
      - dang z z₁ z₂ z₃ z₄ z₁₄ z₂₄ z₃₄ = 0 := by
  have h1 := dot4_self_ne h
  have h2 := dot4_mul_det4 z z₁ z₂ z₃ z₄
  have e1 : det4 z₂ z₁ z₃ z₄ = -det4 z₁ z₂ z₃ z₄ := by unfold det4; ring
  have e2 : det4 z₃ z₁ z₂ z₄ = det4 z₁ z₂ z₃ z₄ := by unfold det4; ring
  have e3 : det4 z₄ z₁ z₂ z₃ = -det4 z₁ z₂ z₃ z₄ := by unfold det4; ring
  have e4 : (det4 z z₁₂ z₃ z₄ + det4 z z₂ z₁₃ z₄ + det4 z z₂ z₃ z₁₄) - (det4 z z₁₂ z₃ z₄ + det4 z z₁ z₂₃ z₄ + det4 z z₁ z₃ z₂₄)
      + (det4 z z₁₃ z₂ z₄ + det4 z z₁ z₂₃ z₄ + det4 z z₁ z₂ z₃₄) - (det4 z z₁₄ z₂ z₃ + det4 z z₁ z₂₄ z₃ + det4 z z₁ z₂ z₃₄) = 0 := by
    unfold det4; ring
  unfold dang
  rw [e1, e2, e3]
  field_simp
  linear_combination dot4 z z * e4 + 4 * h2

end QOU.FluidDynamics.S3
