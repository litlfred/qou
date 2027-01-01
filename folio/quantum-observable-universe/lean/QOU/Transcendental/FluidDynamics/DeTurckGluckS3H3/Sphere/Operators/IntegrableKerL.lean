import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators.AesmOfContinuousOn
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators.Defs

/-!
# The kernels as integrable functions with values in the operators, and the Biot–Savart integrals as convolutions: `integrable_kerL`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Operators`.

Archimedean step: T3 `integrable_kerL`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics

namespace S3

lemma integrable_kerL (e : ℝ) : Integrable (kerL e) vol := by
  have hi := continuous_im
  have hc := continuous_re
  have h2 : Continuous fun z => crossL (im z) := crossL.continuous.comp hi
  refine integrable_of_bound (C := (π + 1) * (‖crossL‖ + |e| * ‖crossL‖ ^ 2))
    (aesm_of_continuousOn (continuousOn_kP.smul ((hc.smul h2).add ((h2.clm_comp h2).const_smul e)).continuousOn)) fun z h1 h => ?_
  have hp := P_nonneg h1
  have hZ := norm_im_le z
  have h0 := norm_nonneg (im z)
  have hx : ‖crossL (im z)‖ ≤ ‖crossL‖ * ‖im z‖ := crossL.le_opNorm _
  have hr : |re z| ≤ 1 := abs_le.2 ⟨neg_one_le_re z, re_le z⟩
  have b1 : ‖re z • crossL (im z)‖ ≤ ‖crossL‖ * ‖im z‖ := by
    rw [norm_smul, Real.norm_eq_abs]
    exact (mul_le_of_le_one_left (norm_nonneg _) hr).trans hx
  have b2 : ‖e • (crossL (im z)).comp (crossL (im z))‖ ≤ |e| * ‖crossL‖ ^ 2 * ‖im z‖ := by
    rw [norm_smul, Real.norm_eq_abs, mul_assoc]
    refine mul_le_mul_of_nonneg_left ?_ (abs_nonneg e)
    calc _ ≤ ‖crossL (im z)‖ * ‖crossL (im z)‖ := ContinuousLinearMap.opNorm_comp_le _ _
      _ ≤ (‖crossL‖ * ‖im z‖) * (‖crossL‖ * 1) := by gcongr; exact hx.trans (by gcongr)
      _ = _ := by ring
  have b3 : ‖kerL e z‖ ≤ kP (re z) * ((‖crossL‖ + |e| * ‖crossL‖ ^ 2) * ‖im z‖) := by
    rw [kerL, norm_smul, Real.norm_of_nonneg hp]
    exact mul_le_mul_of_nonneg_left ((norm_add_le _ _).trans (by linarith)) hp
  calc ‖kerL e z‖ * ‖im z‖ ^ 2 ≤ kP (re z) * ((‖crossL‖ + |e| * ‖crossL‖ ^ 2) * ‖im z‖) * ‖im z‖ ^ 2 := by gcongr
    _ = (kP (re z) * ‖im z‖ * ‖im z‖ ^ 2) * (‖crossL‖ + |e| * ‖crossL‖ ^ 2) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_right (P_mul h1 h) (by positivity)

end S3

end QOU.FluidDynamics
