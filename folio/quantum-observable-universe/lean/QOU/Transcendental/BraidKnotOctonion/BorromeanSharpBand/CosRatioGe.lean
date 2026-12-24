import QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand.NegDerivBorPhiGe

/-!
# `BorromeanSharpBand`, step 7 of 26: `cos_ratio_ge`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BorromeanSharpBand.lean`.

Archimedean step: T3 cos_ratio_ge
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- `cos(u/2+h)/cos(u/2) ≥ 1 − 3h` for `u ≤ 2π/3`, `0 ≤ h ≤ 1`. -/
theorem cos_ratio_ge {h u : ℝ} (hh : 0 < h) (hh1 : h ≤ 1) (h0 : 0 < u) (h1 : u ≤ 2 * π / 3) :
    1 - 3 * h ≤ Real.cos (u / 2 + h) / Real.cos (u / 2) := by
  have hpi := Real.pi_pos
  have hpi3 := Real.pi_gt_three
  have hc : 1 / 2 ≤ Real.cos (u / 2) := by
    rw [← Real.cos_pi_div_three]
    exact Real.cos_le_cos_of_nonneg_of_le_pi (by linarith) (by linarith) (by linarith)
  have hc0 : 0 < Real.cos (u / 2) := by linarith
  rw [le_div_iff₀ hc0, Real.cos_add]
  have hsh : Real.sin h ≤ h := Real.sin_le hh.le
  have hsh0 : 0 ≤ Real.sin h := Real.sin_nonneg_of_nonneg_of_le_pi hh.le (by linarith)
  have hch : 1 - h ^ 2 / 2 ≤ Real.cos h := Real.one_sub_sq_div_two_le_cos
  have hsu : Real.sin (u / 2) ≤ 1 := Real.sin_le_one _
  have hsu0 : 0 ≤ Real.sin (u / 2) := Real.sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith)
  have hcu1 : Real.cos (u / 2) ≤ 1 := Real.cos_le_one _
  nlinarith [mul_le_mul_of_nonneg_left hsh hsu0, mul_nonneg hsu0 hsh0]

end QOU.Knot.FigureEightVolume
