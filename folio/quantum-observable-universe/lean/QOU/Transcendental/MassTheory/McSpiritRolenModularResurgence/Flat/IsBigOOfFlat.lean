import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Corollary16
import MathlibExt.SLTwoEntries
import MathlibExt.MoebiusAtCusp

/-!
# McSpirit–Rolen, Theorem 1.5: functions that are exponentially small at a cusp: `isBigO_of_flat`

A step of `Flat`.

Archimedean step: T2 isBigO_of_flat
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open scoped Real

namespace QOU.MassTheory.McSpiritRolenModularResurgence

/-- A function with an exponentially small bound has the asymptotic series `0`. -/
theorem isBigO_of_flat {u : ℝ → ℂ} {C ε : ℝ} (hC : 0 ≤ C) (hε : 0 < ε) (j : ℝ)
    (h : ∀ᶠ t : ℝ in 𝓝[>] 0, ‖u t‖ ≤ C * t ^ j * Real.exp (-(ε * t⁻¹))) (n : ℕ) :
    u =O[𝓝[>] 0] fun t : ℝ => (t : ℂ) ^ n := by
  obtain ⟨K, hK, hb⟩ := rpow_le_exp ((n : ℝ) - j) hε
  refine IsBigO.of_bound (C * K) ?_
  filter_upwards [h, self_mem_nhdsWithin, nhdsWithin_le_nhds (Iio_mem_nhds one_pos)]
    with t h1 h2 h3
  have h2 : 0 < t := h2
  have h4 := hb t⁻¹ ((one_le_inv₀ h2).2 (le_of_lt h3))
  have h5 : (t⁻¹) ^ ((n : ℝ) - j) = t ^ j * (t ^ n)⁻¹ := by
    rw [Real.inv_rpow h2.le, ← Real.rpow_neg h2.le, neg_sub, Real.rpow_sub h2, Real.rpow_natCast]
    rfl
  rw [h5] at h4
  have h6 : t ^ j ≤ K * Real.exp (ε * t⁻¹) * t ^ n := by
    have := mul_le_mul_of_nonneg_right h4 (pow_nonneg h2.le n)
    rwa [mul_assoc (t ^ j), inv_mul_cancel₀ (by positivity), mul_one] at this
  rw [norm_pow, Complex.norm_real, Real.norm_of_nonneg h2.le]
  refine h1.trans ?_
  calc C * t ^ j * Real.exp (-(ε * t⁻¹))
      ≤ C * (K * Real.exp (ε * t⁻¹) * t ^ n) * Real.exp (-(ε * t⁻¹)) := by gcongr
    _ = C * K * t ^ n * (Real.exp (ε * t⁻¹) * Real.exp (-(ε * t⁻¹))) := by ring
    _ = C * K * t ^ n := by rw [← Real.exp_add, add_neg_cancel, Real.exp_zero, mul_one]

end QOU.MassTheory.McSpiritRolenModularResurgence
