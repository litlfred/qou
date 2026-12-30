import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoFormula

/-!
# The linking number on the 3-sphere as the integral of the kernel `coneK`: `integral_ang_flat`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.LinkEq`.

Archimedean step: T2 `integral_ang_flat`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace QOU.FluidDynamics.S3

local infixl:74 " ⨯₃ " => crossProduct

/-- The integral over the parallel lines is Gauss's kernel. -/
lemma integral_ang_flat {p : S3} (X Y : T3) (u v : T3) (h : X ≠ Y) :
    ∫ ρ in (0 : ℝ)..1, ang ((2 * ρ * (1 - ρ)) • (frame (-p.v) X - frame (-p.v) Y) + (1 - 2 * ρ) • p.v)
      ((2 - 4 * ρ) • (frame (-p.v) X - frame (-p.v) Y) + (-2 : ℝ) • p.v) ((2 * ρ * (1 - ρ)) • frame (-p.v) u)
      ((-(2 * ρ * (1 - ρ))) • frame (-p.v) v) = 2 * π ^ 2 * gauss X Y u v := by
  have hp : ‖-p.v‖ = 1 := by rw [norm_neg, p.norm_v]
  have hW : dot4 (frame (-p.v) (X - Y)) p.v = 0 := by
    have := inner_frame (-p.v) (X - Y)
    rw [inner_neg_left, neg_eq_zero, real_inner_comm] at this
    rw [dot4_eq, this]
  have hw : 0 < ‖X - Y‖ := norm_pos_iff.2 (sub_ne_zero.2 h)
  have hN : dot4 (frame (-p.v) (X - Y)) (frame (-p.v) (X - Y)) = ‖X - Y‖ ^ 2 := by
    rw [dot4_eq, real_inner_self_eq_norm_sq, norm_frame hp]
  simp only [← map_sub, ang_flat _ _ (dot4_v p) hW, hN, intervalIntegral.integral_mul_const, integral_flat hw, det4_frame (dot4_v p)]
  have e : gauss X Y u v = (4 * π)⁻¹ * ‖X - Y‖⁻¹ ^ 3 * triple u v (X - Y) := by
    simp only [gauss, bsK, nrm, smul_dotProduct, smul_eq_mul]
    congr 1
    simp [cross_apply, dotProduct, Fin.sum_univ_three, triple]; ring
  rw [e]
  field_simp
  ring

end QOU.FluidDynamics.S3
