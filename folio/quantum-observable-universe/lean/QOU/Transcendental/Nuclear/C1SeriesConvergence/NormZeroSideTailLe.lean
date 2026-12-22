import QOU.Transcendental.Nuclear.C1SeriesConvergence.SummableOfNormCoeffLe
import Mathlib.Tactic
import Mathlib.Analysis.SpecificLimits.Normed
import QOU.Core.C1SeriesCoeffs

/-!
# `C1SeriesConvergence`, step 2 of 9: `norm_zeroSideTail_le`

Split from `QOU.Transcendental.Nuclear.C1SeriesConvergence` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 norm_zeroSideTail_le
-/

namespace QOU.QBeta.C1Series

/-! ### The C1 `0`-side series -/

/-- The relative size of the subleading part of the denominator. -/
noncomputable def zeroSideTail (p q t : ℂ) (k : ℕ) : ℂ :=
  ((q - 1) * t * p ^ k + (q - 1)) / (t ^ 2 * p ^ (2 * k))

lemma norm_zeroSideTail_le (p q t : ℂ) (ht : t ≠ 0) (hp : 1 < ‖p‖) (k : ℕ) :
    ‖zeroSideTail p q t k‖ ≤ (‖q - 1‖ / ‖t‖ + ‖q - 1‖ / ‖t‖ ^ 2) * (‖p‖⁻¹) ^ k := by
  have hp0 : (0:ℝ) < ‖p‖ := lt_trans zero_lt_one hp
  have ht0 : (0:ℝ) < ‖t‖ := norm_pos_iff.mpr ht
  have hpk : (0:ℝ) < ‖p‖ ^ k := pow_pos hp0 k
  have hmono : (1:ℝ) ≤ ‖p‖ ^ k := one_le_pow₀ hp.le
  have hnum : ‖(q - 1) * t * p ^ k + (q - 1)‖ ≤ ‖q - 1‖ * ‖t‖ * ‖p‖ ^ k + ‖q - 1‖ := by
    refine (norm_add_le _ _).trans ?_
    rw [norm_mul, norm_mul, norm_pow]
  have hden : ‖t ^ 2 * p ^ (2 * k)‖ = ‖t‖ ^ 2 * (‖p‖ ^ k) ^ 2 := by
    rw [norm_mul, norm_pow, norm_pow, mul_comm 2 k, pow_mul]
  have hstep : ‖zeroSideTail p q t k‖
      ≤ (‖q - 1‖ * ‖t‖ * ‖p‖ ^ k + ‖q - 1‖) / (‖t‖ ^ 2 * (‖p‖ ^ k) ^ 2) := by
    rw [zeroSideTail, norm_div, hden]
    exact div_le_div_of_nonneg_right hnum (by positivity)
  refine hstep.trans ?_
  have hinvp : (‖p‖⁻¹) ^ k = (‖p‖ ^ k)⁻¹ := inv_pow ‖p‖ k
  have hsplit2 : (‖q - 1‖ * ‖t‖ * ‖p‖ ^ k + ‖q - 1‖) / (‖t‖ ^ 2 * (‖p‖ ^ k) ^ 2)
      = ‖q - 1‖ / ‖t‖ * (‖p‖⁻¹) ^ k + ‖q - 1‖ / ‖t‖ ^ 2 * ((‖p‖⁻¹) ^ k) ^ 2 := by
    rw [hinvp]
    field_simp
  rw [hsplit2]
  have hY0 : (0:ℝ) < (‖p‖⁻¹) ^ k := by positivity
  have hY1 : (‖p‖⁻¹) ^ k ≤ 1 := by rw [hinvp]; exact inv_le_one_of_one_le₀ hmono
  have hq : (0:ℝ) ≤ ‖q - 1‖ / ‖t‖ ^ 2 := by positivity
  nlinarith [mul_nonneg hq (mul_nonneg hY0.le (sub_nonneg.mpr hY1))]
end QOU.QBeta.C1Series
