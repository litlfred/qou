import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence
import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.MedianRay

/-!
# The asymptotic series of a ray integral, and uniqueness of asymptotic series: `pow_isBigO`

A step of `Asymptotic`.

Archimedean step: T2 pow_isBigO
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

theorem pow_isBigO {n k : ℕ} (h : k ≤ n) (c : ℂ) :
    (fun t : ℝ => c * (I * t) ^ n) =O[𝓝[>] 0] fun t : ℝ => (t : ℂ) ^ k := by
  refine IsBigO.of_bound ‖c‖ ?_
  filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds (Iio_mem_nhds one_pos)] with t h0 h1
  have h0' : (0 : ℝ) < t := h0
  rw [norm_mul, norm_pow, norm_mul, norm_I, one_mul, norm_pow, Complex.norm_real,
    Real.norm_of_nonneg h0'.le]
  exact mul_le_mul_of_nonneg_left (pow_le_pow_of_le_one h0'.le (le_of_lt h1) h) (norm_nonneg _)

end QOU.MassTheory.McSpiritRolenModularResurgence
