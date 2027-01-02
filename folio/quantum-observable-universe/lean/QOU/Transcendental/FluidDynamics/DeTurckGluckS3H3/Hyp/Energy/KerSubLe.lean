import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.CrossSplit
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.DklLe
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.KqLe
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.RelDle
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.RelLe

/-!
# The Biot–Savart field of a field without divergence has finite energy: `ker_sub_le`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy`.

Archimedean step: T3 `ker_sub_le`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {V : H3 → T3}

section bounds

variable (y x : H3) (v : T3)

/-- **The kernel is a derivative up to a remainder of the order `1/c²`.** -/
lemma ker_sub_le (hc : 2 ≤ ch x) :
    ‖ker x v - (ch y⁻¹)⁻¹ • cross (hy y⁻¹) (dkl x v)‖ ≤ 28 * ch (y * x) ^ 2 * ‖v‖ / ch x ^ 2 := by
  have h0 := ch_pos x
  have hC := ch_pos y⁻¹
  have h1 := one_le_ch (y * x)
  obtain ⟨q1, q2⟩ := kq_le hc
  have hk : kp (ch x) = ch x ^ 3 * kq (ch x) / ch x ^ 2 := by rw [kp]; field_simp
  have e : ker x v - (ch y⁻¹)⁻¹ • cross (hy y⁻¹) (dkl x v) =
      kp (ch x) • cross (hy x - (ch x / ch y⁻¹) • hy y⁻¹) (dhy x v - (inner ℝ (gch x) v / ch y⁻¹) • hy y⁻¹) +
        ((ch x ^ 3 * kq (ch x) - 1) * (ch y⁻¹)⁻¹) • cross (hy y⁻¹) (dkl x v) := by
    rw [ker, cross_split (hy x) (dhy x v) (hy y⁻¹) (c := ch x) (C := ch y⁻¹) (m := inner ℝ (gch x) v) h0.ne', dkl, kp]
    module
  have hO : ‖hy y⁻¹‖ ≤ ch y⁻¹ := by
    refine abs_le_of_sq_le_sq' ?_ hC.le |>.2
    rw [norm_hy_sq]; linarith
  have b1 := (norm_cross_le (hy x - (ch x / ch y⁻¹) • hy y⁻¹) (dhy x v - (inner ℝ (gch x) v / ch y⁻¹) • hy y⁻¹)).trans
    (mul_le_mul (rel_le y x) (rel_dle y x v) (norm_nonneg _) (by positivity))
  have b2 := (norm_cross_le (hy y⁻¹) (dkl x v)).trans (mul_le_mul hO (dkl_le x v) (norm_nonneg _) hC.le)
  have h4 : 4 / ch x ^ 2 ≤ 1 := by rw [div_le_one (by positivity)]; nlinarith
  rw [e]
  refine (norm_add_le _ _).trans ?_
  rw [norm_smul, norm_smul, norm_mul, norm_inv, Real.norm_of_nonneg hC.le, Real.norm_of_nonneg (sub_nonneg.2 q2), hk,
    Real.norm_of_nonneg (by positivity)]
  calc _ ≤ 2 / ch x ^ 2 * (ch (y * x) * (2 * ch (y * x) * ‖v‖)) + 4 / ch x ^ 2 * (ch y⁻¹)⁻¹ * (ch y⁻¹ * (3 * ‖v‖)) := by
        gcongr <;> linarith
    _ = (4 * ch (y * x) ^ 2 + 12) * ‖v‖ / ch x ^ 2 := by field_simp; ring
    _ ≤ _ := by gcongr; nlinarith

end bounds

end QOU.FluidDynamics.H3
