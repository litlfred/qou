import QOU.Transcendental.Nuclear.C1SeriesConvergence.NormZeroSideTailLe
import QOU.Transcendental.Nuclear.C1SeriesConvergence.NormLeOfRatioLeOneAddGeometric
import Mathlib.Tactic
import Mathlib.Analysis.SpecificLimits.Normed
import QOU.Core.C1SeriesCoeffs

/-!
# `C1SeriesConvergence`, step 8 of 9: `norm_zeroSideRatio_le`

Split from `QOU.Transcendental.Nuclear.C1SeriesConvergence` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 norm_zeroSideRatio_le
-/

namespace QOU.QBeta.C1Series

lemma norm_zeroSideRatio_le (p q t : ℂ) (ht : t ≠ 0) (hp : p ≠ 0) (k : ℕ)
    (hu : ‖zeroSideTail p q t k‖ ≤ 1 / 2) :
    ‖zeroSideRatio p q t k‖ ≤ 1 + 2 * ‖zeroSideTail p q t k‖ := by
  set u := zeroSideTail p q t k with hudef
  have hge : (1:ℝ) - ‖u‖ ≤ ‖1 + u‖ := by
    have h := norm_sub_norm_le (1 : ℂ) (-u)
    simp only [norm_one, norm_neg, sub_neg_eq_add] at h
    exact h
  have hpos : (0:ℝ) < ‖1 + u‖ := by linarith
  have hmul : 1 ≤ (1 + 2 * ‖u‖) * ‖1 + u‖ := by nlinarith [norm_nonneg u]
  rw [zeroSideRatio_eq p q t ht hp k, norm_inv]
  calc ‖1 + u‖⁻¹ = 1 * ‖1 + u‖⁻¹ := (one_mul _).symm
    _ ≤ ((1 + 2 * ‖u‖) * ‖1 + u‖) * ‖1 + u‖⁻¹ :=
        mul_le_mul_of_nonneg_right hmul (inv_nonneg.mpr hpos.le)
    _ = 1 + 2 * ‖u‖ := by field_simp
end QOU.QBeta.C1Series
