import QOU.Nuclear.DeuteronBondDrop
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Archimedean `Real.log` wrapper for `DeuteronBondDrop`

Combines the ordered-field rational bounds `DeuteronBondDrop.ratio_deficit_bounds` with
`Real.log_le_sub_one_of_pos`.
-/

namespace QOU.Nuclear.DeuteronBondDrop

/-- Two-sided bound on the log drop for `0 < x ≤ 1/4`:
`(3/4)·x² ≤ −log(1 − y) ≤ (11/10)·x²`, `y = x²(1+x)(3+x)/(4+x−3x²−x³)`. -/
theorem log_drop_bounds (x : ℝ) (hx0 : 0 < x) (hx1 : x ≤ 1 / 4) :
    (3 / 4) * x ^ 2 ≤
        -Real.log (1 - x ^ 2 * (1 + x) * (3 + x) / (4 + x - 3 * x ^ 2 - x ^ 3)) ∧
      -Real.log (1 - x ^ 2 * (1 + x) * (3 + x) / (4 + x - 3 * x ^ 2 - x ^ 3)) ≤
        (11 / 10) * x ^ 2 := by
  obtain ⟨hD, hDN, hy, hb⟩ := ratio_deficit_bounds x hx0 hx1
  have h1y : 1 - x ^ 2 * (1 + x) * (3 + x) / (4 + x - 3 * x ^ 2 - x ^ 3) =
      ((4 + x - 3 * x ^ 2 - x ^ 3) - x ^ 2 * (1 + x) * (3 + x)) /
        (4 + x - 3 * x ^ 2 - x ^ 3) := by
    rw [sub_div, div_self hD.ne']
  rw [h1y]
  have hpos : 0 < ((4 + x - 3 * x ^ 2 - x ^ 3) - x ^ 2 * (1 + x) * (3 + x)) /
      (4 + x - 3 * x ^ 2 - x ^ 3) := div_pos hDN hD
  constructor
  · have hl := Real.log_le_sub_one_of_pos hpos
    have hz : ((4 + x - 3 * x ^ 2 - x ^ 3) - x ^ 2 * (1 + x) * (3 + x)) /
        (4 + x - 3 * x ^ 2 - x ^ 3) - 1 =
        -(x ^ 2 * (1 + x) * (3 + x) / (4 + x - 3 * x ^ 2 - x ^ 3)) := by
      rw [sub_div, div_self hD.ne']; ring
    linarith
  · have hu := Real.log_le_sub_one_of_pos (inv_pos.mpr hpos)
    rw [Real.log_inv, inv_div] at hu
    have hz : (4 + x - 3 * x ^ 2 - x ^ 3) /
        ((4 + x - 3 * x ^ 2 - x ^ 3) - x ^ 2 * (1 + x) * (3 + x)) - 1 =
        x ^ 2 * (1 + x) * (3 + x) /
          ((4 + x - 3 * x ^ 2 - x ^ 3) - x ^ 2 * (1 + x) * (3 + x)) := by
      rw [div_sub_one hDN.ne']; congr 1; ring
    linarith

/-- The deuteron log drop `−log r₂`, `r₂ = t₄/t₁`, lies in `[(3/4)x², (11/10)x²]`
for `0 < x ≤ 1/4`, given the closed-form trace values `ht1`, `ht4`. -/
theorem deuteron_log_drop_bounds (x t1 t4 : ℝ) (hx0 : 0 < x) (hx1 : x ≤ 1 / 4)
    (ht1 : t1 = 1 - x ^ 2 * (3 + x) / (4 + x))
    (ht4 : t4 = 1 - x ^ 2 * (3 + x) * (2 + x) / (4 + x)) :
    (3 / 4) * x ^ 2 ≤ -Real.log (t4 / t1) ∧ -Real.log (t4 / t1) ≤ (11 / 10) * x ^ 2 := by
  obtain ⟨hD, _, _, _⟩ := ratio_deficit_bounds x hx0 hx1
  have h := one_sub_ratio x t1 t4 (by linarith) hD.ne' ht1 ht4
  have hr : t4 / t1 = 1 - x ^ 2 * (1 + x) * (3 + x) / (4 + x - 3 * x ^ 2 - x ^ 3) := by
    rw [← h]; ring
  rw [hr]
  exact log_drop_bounds x hx0 hx1

end QOU.Nuclear.DeuteronBondDrop
