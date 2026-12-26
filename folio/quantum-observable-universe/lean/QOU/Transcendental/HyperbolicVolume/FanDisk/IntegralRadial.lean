import QOU.Transcendental.HyperbolicVolume.FanIntegral
import Mathlib.Analysis.SpecialFunctions.PolarCoord
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

set_option autoImplicit false

/-!
# Fans over a disk: `integral_radial`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.FanDisk`.

Archimedean step: T3 `integral_radial`
-/

open Real MeasureTheory Set

namespace QOU.HyperbolicVolume

/-- The radial integral: `∫₀^a r / (2(1 − r²)) dr = −¼ log(1 − a²)` for `0 ≤ a < 1`. -/
theorem integral_radial {a : ℝ} (ha0 : 0 ≤ a) (ha : a < 1) :
    ∫ r in (0:ℝ)..a, r * (1 / (2 * (1 - r ^ 2))) = -(1 / 4) * Real.log (1 - a ^ 2) := by
  have hder : ∀ r ∈ uIcc (0:ℝ) a, HasDerivAt (fun r => -(1 / 4) * Real.log (1 - r ^ 2))
      (r * (1 / (2 * (1 - r ^ 2)))) r := by
    intro r hr
    rw [uIcc_of_le ha0] at hr
    have h1 : 0 < 1 - r ^ 2 := by nlinarith [hr.1, hr.2]
    have := ((hasDerivAt_pow 2 r).const_sub 1).log h1.ne'
    convert this.const_mul (-(1 / 4)) using 1
    field_simp
    ring
  have hcont : ContinuousOn (fun r : ℝ => r * (1 / (2 * (1 - r ^ 2)))) (uIcc 0 a) := by
    rw [uIcc_of_le ha0]
    refine ContinuousOn.mul continuousOn_id (ContinuousOn.div continuousOn_const ?_ ?_)
    · fun_prop
    · intro r hr; nlinarith [hr.1, hr.2]
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hder (hcont.intervalIntegrable)]
  simp

end QOU.HyperbolicVolume
