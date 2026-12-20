import QOU.Transcendental.BraidKnotOctonion.ClausenValueBounds.AbsCl2PiDivThreeSubLe

/-!
# `ClausenValueBounds`, step 10 of 10: `abs_VOL_4_1_sub_decimal_lt`

Split from `QOU.Transcendental.BraidKnotOctonion.ClausenValueBounds` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Knot

open Real

/-- **The exact volume meets its decimal carrier**: the transcendental
    `VOL_4_1 = 2·Cl₂(π/3)` and the 30-digit approximation carrier
    `VOL_4_1_decimal` agree within `1/10` — machine-certified, closing the
    "no formal identity is claimed" gap at the first decimal.
    (bean qou-44ma) -/
theorem abs_VOL_4_1_sub_decimal_lt :
    |FigureEightVolume.VOL_4_1 - FigureEightVolume.VOL_4_1_decimal|
      < 1 / 10 := by
  have h := abs_Cl_2_pi_div_three_sub_le
  have h1 := sqrt_three_gt
  have h2 := sqrt_three_lt
  rw [abs_le] at h
  have hV : FigureEightVolume.VOL_4_1
      = 2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3) := rfl
  have hD : FigureEightVolume.VOL_4_1_decimal
      = (2029883212819307250042405108549 : ℝ) / 10 ^ 30 := rfl
  rw [hV, hD, abs_lt]
  constructor <;> nlinarith [h.1, h.2]

end QOU.Knot
