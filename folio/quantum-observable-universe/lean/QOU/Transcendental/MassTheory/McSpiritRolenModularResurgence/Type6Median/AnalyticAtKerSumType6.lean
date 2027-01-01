import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Median.HasGermType6

/-!
# The median sum of the Type-6 series: `analyticAt_kerSum_type6`

A step of `Type6Median`.

Archimedean step: T2 analyticAt_kerSum_type6
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory Asymptotics

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum MathlibExt.EisensteinHalf
open scoped Real

/-- The analyticity of the kernel sum along a ray. -/
theorem analyticAt_kerSum_type6 {u : ℂ} (hu : ∀ m : ℕ, 0 < m → u ≠ aa * m ∧ u ≠ -(aa * m)) :
    AnalyticAt ℂ (kerSum dd aa (dk 1)) u := by
  refine analyticAt_kerSum (by simp [dd]) aa_ne (fun x hx => dk_small 1 hx)
    (analyticAt_dk_ball 1) hdd
    fun m hm _ => ?_
  have h0 : aa * (m : ℂ) ≠ 0 := mul_ne_zero aa_ne (by exact_mod_cast hm.ne')
  refine analyticAt_dk 1 (fun h => (hu m hm).1 ?_) (fun h => (hu m hm).2 ?_)
  · rwa [div_eq_one_iff_eq h0] at h
  · rw [div_eq_iff h0] at h; rw [h]; ring

end QOU.MassTheory.McSpiritRolenModularResurgence
