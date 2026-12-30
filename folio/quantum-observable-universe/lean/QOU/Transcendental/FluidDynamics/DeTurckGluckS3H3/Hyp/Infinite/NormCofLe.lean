import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.DhyInner

/-!
# A Biot–Savart field of infinite energy: `norm_cof_le`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite`.

Archimedean step: T3 `norm_cof_le`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics.H3

/-- The cofactors of `v ↦ ∂ᵥO` are of the order `c`. -/
lemma norm_cof_le (g : H3) (P Q : T3) : ‖cross (dhy g P) (dhy g Q)‖ ≤ 2 * ch g * (‖P‖ * ‖Q‖) := by
  have hC := one_le_ch g
  have hN : ‖gch g‖ ^ 2 = ch g ^ 2 - 1 := by rw [norm_gch, norm_hy_sq]
  have b1 := abs_real_inner_le_norm (gch g) P
  have b2 := abs_real_inner_le_norm (gch g) Q
  have b3 := abs_real_inner_le_norm P Q
  refine abs_le_of_sq_le_sq' ?_ (by positivity) |>.2
  rw [norm_cross_sq, dhy_sq, dhy_sq, dhy_inner]
  set p := (inner ℝ (gch g) P : ℝ)
  set q := (inner ℝ (gch g) Q : ℝ)
  set r := (inner ℝ P Q : ℝ)
  have e1 : p ^ 2 ≤ (‖gch g‖ * ‖P‖) ^ 2 := by rw [← sq_abs]; gcongr
  have e2 : q ^ 2 ≤ (‖gch g‖ * ‖Q‖) ^ 2 := by rw [← sq_abs]; gcongr
  have e3 : |r * (p * q)| ≤ ‖P‖ * ‖Q‖ * (‖gch g‖ * ‖P‖ * (‖gch g‖ * ‖Q‖)) := by rw [abs_mul, abs_mul]; gcongr
  have e4 := neg_le_of_abs_le e3
  have e5 : ‖P‖ * ‖Q‖ * (‖gch g‖ * ‖P‖ * (‖gch g‖ * ‖Q‖)) = (ch g ^ 2 - 1) * (‖P‖ ^ 2 * ‖Q‖ ^ 2) := by rw [← hN]; ring
  have e6 : ‖P‖ ^ 2 * q ^ 2 ≤ (ch g ^ 2 - 1) * (‖P‖ ^ 2 * ‖Q‖ ^ 2) := by
    calc _ ≤ ‖P‖ ^ 2 * (‖gch g‖ * ‖Q‖) ^ 2 := by gcongr
      _ = _ := by rw [← hN]; ring
  have e7 : ‖Q‖ ^ 2 * p ^ 2 ≤ (ch g ^ 2 - 1) * (‖P‖ ^ 2 * ‖Q‖ ^ 2) := by
    calc _ ≤ ‖Q‖ ^ 2 * (‖gch g‖ * ‖P‖) ^ 2 := by gcongr
      _ = _ := by rw [← hN]; ring
  have e8 : 0 ≤ ‖P‖ ^ 2 * ‖Q‖ ^ 2 := by positivity
  nlinarith [sq_nonneg r]

end QOU.FluidDynamics.H3
