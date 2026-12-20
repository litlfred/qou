import QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma4Reduction.NormWhiteheadGaussParamLe

/-!
# `WhiteheadLemma4Reduction`, step 4 of 10: `sqrt_le_inv_norm_cpow_half`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma4Reduction` so that each module carries one archimedean step.
The file's overview is in `WhiteheadLemma4Reduction.lean`. Statement and proof unchanged.

Archimedean step: T3 sqrt_le_inv_norm_cpow_half
-/

namespace QOU.Knot.FigureEightVolume
open Real _root_.MathlibExt

/-- `‖a^{1/2}‖⁻¹ ≥ √N` for `a = (1+i)/(2N)`. -/
theorem sqrt_le_inv_norm_cpow_half {N : ℕ} (hN : 0 < N) :
    Real.sqrt N ≤ ‖whiteheadGaussParam N ^ (1 / 2 : ℂ)‖⁻¹ := by
  have hNpos : (0:ℝ) < N := by exact_mod_cast hN
  have hsq := norm_cpow_half_sq (whiteheadGaussParam N)
  have hle := norm_whiteheadGaussParam_le hN
  have hre := whiteheadGaussParam_re hN
  have hne : whiteheadGaussParam N ≠ 0 := by
    intro h; rw [h] at hre; simp at hre; omega
  have hpos : 0 < ‖whiteheadGaussParam N ^ (1 / 2 : ℂ)‖ := by
    have : 0 < ‖whiteheadGaussParam N‖ := norm_pos_iff.mpr hne
    nlinarith [norm_nonneg (whiteheadGaussParam N ^ (1 / 2 : ℂ))]
  set t := ‖whiteheadGaussParam N ^ (1 / 2 : ℂ)‖
  have hs := Real.sq_sqrt hNpos.le
  have hs0 := Real.sqrt_nonneg (N:ℝ)
  -- `t² ≤ 1/N`, so `t · √N ≤ 1`
  have ht2 : t ^ 2 * N ≤ 1 := by
    rw [hsq]; rw [le_div_iff₀ hNpos] at hle; linarith
  have htN : t * Real.sqrt N ≤ 1 := by
    have : (t * Real.sqrt N) ^ 2 ≤ 1 := by rw [mul_pow, hs]; exact ht2
    nlinarith [mul_nonneg hpos.le hs0]
  rw [← one_div, le_div_iff₀ hpos]
  linarith [mul_comm t (Real.sqrt N)]

end QOU.Knot.FigureEightVolume
