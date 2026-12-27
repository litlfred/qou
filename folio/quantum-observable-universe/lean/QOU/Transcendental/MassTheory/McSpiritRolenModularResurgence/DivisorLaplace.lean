import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.DivisorLaplace.TsumDkLapLower

/-!
# Divisor sums of a Laplace integral

The Laplace integrals of `2x / (1 - x²)` on a ray, summed with the divisor function, give the double
series: `dbl a` for a ray below the poles, `dbl (-a)` for a ray above.

Archimedean step: T2 tsum_dkLap_upper
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open MathlibExt.MedianSum (integral_pow_mul_exp integrable_pow_mul_exp integral_pow_mul_exp_real)
open MathlibExt.EisensteinHalf

/-- **The lateral sum on the upper ray.** -/
theorem tsum_dkLap_upper {e : ℂ} (hn : ‖e‖ = 1) (he : 0 < e.im) {a : ℂ} (ha : 0 < (a * e).re)
    (hc : -a ∈ cutImag) :
    ∑' n : ℕ, (ArithmeticFunction.sigma 0 n : ℂ) * dkLap e (2 * Real.pi * n * a) = -dbl (-a) := by
  rw [← tsum_dkLap_lower (e := -e) (by rwa [norm_neg]) (by simpa using he) (by simpa using ha) hc]
  refine tsum_congr fun n => ?_
  rw [← dkLap_neg]; congr 2; ring

end QOU.MassTheory.McSpiritRolenModularResurgence
