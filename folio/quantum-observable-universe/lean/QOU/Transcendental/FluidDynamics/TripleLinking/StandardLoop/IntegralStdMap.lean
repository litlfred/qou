import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.Defs

/-!
# A path from `1` to `exp (-2π t i)` and the degree of the loop of rotations that it gives: `integral_stdMap`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop`.

Archimedean step: T2 `integral_stdMap`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The integral of the pulled back area form. -/
lemma integral_stdMap : ∫ q in Ioc (0 : ℝ) 1 ×ˢ Ioc (0 : ℝ) 1, 2 * π * deriv (fun u => cos (π * riseA u)) q.2 = -(4 * π) := by
  have c : ContDiff ℝ 1 fun u => cos (π * riseA u) := contDiff_cos.comp (contDiff_const.mul isSmoothStep_riseA.smooth)
  have h : ∫ u in (0 : ℝ)..1, deriv (fun u => cos (π * riseA u)) u = -2 := by
    rw [intervalIntegral.integral_deriv_eq_sub (fun u _ => c.differentiable one_ne_zero u) ((c.continuous_deriv le_rfl).intervalIntegrable _ _)]
    rw [isSmoothStep_riseA.one (by norm_num), isSmoothStep_riseA.zero (by norm_num)]
    norm_num
  rw [Measure.volume_eq_prod, integral_const_mul, ← Measure.prod_restrict, integral_fun_snd]
  rw [intervalIntegral.integral_of_le zero_le_one] at h
  rw [h]; simp; ring

end QOU.TripleLinking
