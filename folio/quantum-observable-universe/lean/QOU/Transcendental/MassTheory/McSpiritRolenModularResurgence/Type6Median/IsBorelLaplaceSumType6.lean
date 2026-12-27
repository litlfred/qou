import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Median.LapType6Eq

/-!
# The median sum of the Type-6 series: `isBorelLaplaceSum_type6`

A step of `Type6Median`.

Archimedean step: T2 isBorelLaplaceSum_type6
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory Asymptotics

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum MathlibExt.EisensteinHalf
open scoped Real

theorem isBorelLaplaceSum_type6 {θ : ℝ} {w : ℂ} (hw : 0 < w.im) (h : 0 < Real.cos (θ - w.arg))
    (hθ : Real.cos θ ≠ 0) : IsBorelLaplaceSum type6Series θ w
      (4 * I / π * (w⁻¹ * -dbl (if 0 < Real.cos θ then I / w else -(I / w)))) := by
  have hw0 : w ≠ 0 := fun h0 => by simp [h0] at hw
  obtain ⟨h1, h2⟩ := re_dir θ hw0 h
  have e2 : laplaceIntegrand (fun u => 4 * I / π * kerSum dd aa (dk 1) u) θ w =
      fun t => 4 * I / π * lapIntg (kerSum dd aa (dk 1)) θ w t := by
    funext t
    rw [laplaceIntegrand, lapIntg, neg_div,
      show (t : ℂ) * exp (θ * I) / w = exp (θ * I) / w * t by ring]
    ring
  refine ⟨h2, _, hasGerm_type6, fun t _ => analyticAt_const.mul (analyticAt_ray hθ t), ?_, ?_⟩
  · rw [e2]; exact (lap_type6 h1 hθ).1.const_mul _
  · rw [e2, integral_const_mul, ← lap_type6_eq hw h hθ, lap]; ring

end QOU.MassTheory.McSpiritRolenModularResurgence
