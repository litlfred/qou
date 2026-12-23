import QOU.Transcendental.HyperbolicVolume.FanDisk.IntegralRadial

set_option autoImplicit false

/-!
# Fans over a disk: `lintegral_radial`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.FanDisk`.

Archimedean step: T3 `lintegral_radial`
-/

open Real MeasureTheory Set

namespace QOU.HyperbolicVolume

theorem lintegral_radial {a : ℝ} (ha0 : 0 ≤ a) (ha : a < 1) :
    ∫⁻ r in Ioc (0:ℝ) a, ENNReal.ofReal (r * (1 / (2 * (1 - r ^ 2))))
      = ENNReal.ofReal (-(1 / 4) * Real.log (1 - a ^ 2)) := by
  have hcont : ContinuousOn (fun r : ℝ => r * (1 / (2 * (1 - r ^ 2)))) (Icc 0 a) := by
    refine ContinuousOn.mul continuousOn_id (ContinuousOn.div continuousOn_const ?_ ?_)
    · fun_prop
    · intro r hr; nlinarith [hr.1, hr.2]
  have hint : IntegrableOn (fun r : ℝ => r * (1 / (2 * (1 - r ^ 2)))) (Ioc 0 a) :=
    (hcont.integrableOn_Icc).mono_set Ioc_subset_Icc_self
  rw [← ofReal_integral_eq_lintegral_ofReal hint, ← intervalIntegral.integral_of_le ha0,
    integral_radial ha0 ha]
  filter_upwards [ae_restrict_mem measurableSet_Ioc] with r hr
  have : 0 < 1 - r ^ 2 := by nlinarith [hr.1, hr.2]
  exact mul_nonneg hr.1.le (by positivity)

end QOU.HyperbolicVolume
