import QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay.OneLeTwoSinPiDivFour

/-!
# `WhiteheadTailDecay`, step 7 of 17: `log_cot_le`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadTailDecay.lean`.

Archimedean step: T3 log_cot_le
-/

namespace QOU.Knot.WhiteheadInner
open Real QOU.Knot.FigureEightVolume

/-- `log cot t ≤ −(2/π)(t − π/4)` on `[π/4, π/2)`. -/
theorem log_cot_le {t : ℝ} (h1 : π / 4 ≤ t) (h2 : t < π / 2) :
    Real.log (Real.cos t) - Real.log (Real.sin t) ≤ -(2 / π * (t - π / 4)) := by
  have hpi := Real.pi_pos
  have hs : 0 < Real.sin t := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hc : 0 < Real.cos t := Real.cos_pos_of_mem_Ioo ⟨by linarith, h2⟩
  have hs1 : Real.sin t ≤ 1 := Real.sin_le_one t
  have hJ := jordan (t := t - π / 4) (by linarith) (by linarith)
  have hJ0 : 0 ≤ 2 / π * (t - π / 4) := by
    have : 0 ≤ t - π / 4 := by linarith
    positivity
  have h2s := one_le_two_sin_pi_div_four
  have hcs : Real.cos t - Real.sin t ≤ -(2 / π * (t - π / 4)) := by
    rw [cos_sub_sin_eq]
    nlinarith [mul_le_mul_of_nonneg_left hJ (by linarith : (0:ℝ) ≤ 2 * Real.sin (π / 4))]
  rw [← Real.log_div hc.ne' hs.ne']
  refine le_trans (Real.log_le_sub_one_of_pos (by positivity)) ?_
  rw [div_sub_one hs.ne', div_le_iff₀ hs]
  nlinarith

end QOU.Knot.WhiteheadInner
