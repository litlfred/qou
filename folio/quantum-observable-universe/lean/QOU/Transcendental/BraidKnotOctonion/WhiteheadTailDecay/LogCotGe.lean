import QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay.LogCotLe

/-!
# `WhiteheadTailDecay`, step 8 of 17: `log_cot_ge`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadTailDecay.lean`.

Archimedean step: T3 log_cot_ge
-/

namespace QOU.Knot.WhiteheadInner
open Real QOU.Knot.FigureEightVolume

/-- `log cot t ≥ (2/π)(π/4 − t)` on `(0, π/4]`. -/
theorem log_cot_ge {t : ℝ} (h1 : 0 < t) (h2 : t ≤ π / 4) :
    2 / π * (π / 4 - t) ≤ Real.log (Real.cos t) - Real.log (Real.sin t) := by
  have hpi := Real.pi_pos
  have hs : 0 < Real.sin t := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hc : 0 < Real.cos t := Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have hc1 : Real.cos t ≤ 1 := Real.cos_le_one t
  have hJ := jordan (t := π / 4 - t) (by linarith) (by linarith)
  have hJ0 : 0 ≤ 2 / π * (π / 4 - t) := by
    have : 0 ≤ π / 4 - t := by linarith
    positivity
  have h2s := one_le_two_sin_pi_div_four
  have hcs : 2 / π * (π / 4 - t) ≤ Real.cos t - Real.sin t := by
    rw [cos_sub_sin_eq, show t - π / 4 = -(π / 4 - t) by ring, Real.sin_neg]
    nlinarith [mul_le_mul_of_nonneg_left hJ (by linarith : (0:ℝ) ≤ 2 * Real.sin (π / 4))]
  have hlog : 1 - Real.sin t / Real.cos t ≤ Real.log (Real.cos t) - Real.log (Real.sin t) := by
    have h := Real.log_le_sub_one_of_pos (x := Real.sin t / Real.cos t) (by positivity)
    rw [Real.log_div hs.ne' hc.ne'] at h
    linarith
  refine le_trans ?_ hlog
  rw [show 1 - Real.sin t / Real.cos t = (Real.cos t - Real.sin t) / Real.cos t by field_simp,
    le_div_iff₀ hc]
  nlinarith

end QOU.Knot.WhiteheadInner
