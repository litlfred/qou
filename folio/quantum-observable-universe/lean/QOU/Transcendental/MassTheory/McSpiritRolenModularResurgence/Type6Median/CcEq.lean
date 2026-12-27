import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Type6Median.AaNe

/-!
# The median sum of the Type-6 series: `cc_eq`

A step of `Type6Median`.

Archimedean step: T2 cc_eq
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory Asymptotics

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum MathlibExt.EisensteinHalf
open scoped Real

/-- The Taylor coefficients of the kernel sum. -/
noncomputable def cc (n : ℕ) : ℂ := kk n * kerSum dd aa (fun x => x ^ n) 1

theorem cc_eq (n : ℕ) : cc n = kk n * ∑' m : ℕ, dd m / (aa * m) ^ (n + 1) := by
  rw [cc, kerSum]; congr 1
  exact tsum_congr fun m => by rw [one_div, inv_pow, pow_succ']; field_simp

end QOU.MassTheory.McSpiritRolenModularResurgence
