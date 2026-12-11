import QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay.LogRatioLe

/-!
# `WhiteheadTailDecay`, step 3 of 17: `log_ratio_ge`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadTailDecay.lean`.

Archimedean step: T3 log_ratio_ge
-/

namespace QOU.Knot.WhiteheadInner
open Real QOU.Knot.FigureEightVolume

/-- The mirror bound for `a ≤ a*`. -/
theorem log_ratio_ge {a s : ℝ} (hs0 : 0 ≤ s) (hsπ : s ≤ π)
    (ha1 : 0 < a) (ha2 : a ≤ π / 2 - s / 2) :
    2 / π * Real.sin s * ((π / 2 - s / 2) - a)
      ≤ Real.log (2 * Real.sin (a + s)) - Real.log (2 * Real.sin a) := by
  have hpi := Real.pi_pos
  have hsa : 0 < Real.sin a := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hsas : 0 < Real.sin (a + s) := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hsas1 : Real.sin (a + s) ≤ 1 := Real.sin_le_one _
  have hss : 0 ≤ Real.sin s := Real.sin_nonneg_of_nonneg_of_le_pi hs0 hsπ
  have hsh : 0 ≤ Real.sin (s / 2) := Real.sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith)
  have hch : Real.cos (s / 2) ≤ 1 := Real.cos_le_one _
  have hss2 : Real.sin s ≤ 2 * Real.sin (s / 2) := by
    have h2 := Real.sin_two_mul (s / 2)
    rw [show 2 * (s / 2) = s by ring] at h2
    rw [h2]
    nlinarith
  have hdiff : Real.sin (a + s) - Real.sin a = 2 * Real.sin (s / 2) * Real.cos (a + s / 2) := by
    rw [Real.sin_sub_sin]
    rw [show (a + s - a) / 2 = s / 2 by ring, show (a + s + a) / 2 = a + s / 2 by ring]
  have hcos : Real.cos (a + s / 2) = Real.sin ((π / 2 - s / 2) - a) := by
    rw [← Real.cos_pi_div_two_sub]; congr 1; ring
  have hJ := jordan (t := (π / 2 - s / 2) - a) (by linarith) (by linarith)
  set d := (π / 2 - s / 2) - a with hd
  have hd0 : 0 ≤ d := by linarith
  have hnum : Real.sin s * (2 / π * d) ≤ Real.sin (a + s) - Real.sin a := by
    rw [hdiff, hcos]
    have h1 : 0 ≤ 2 / π * d := by positivity
    nlinarith [mul_le_mul_of_nonneg_left hJ hsh, mul_le_mul_of_nonneg_right hss2 h1]
  rw [← Real.log_div (by positivity) (by positivity)]
  have hratio : 2 * Real.sin (a + s) / (2 * Real.sin a) = Real.sin (a + s) / Real.sin a := by
    field_simp
  rw [hratio]
  -- log x ≥ 1 − 1/x
  have hlog : 1 - Real.sin a / Real.sin (a + s) ≤ Real.log (Real.sin (a + s) / Real.sin a) := by
    have h := Real.log_le_sub_one_of_pos (x := Real.sin a / Real.sin (a + s)) (by positivity)
    rw [Real.log_div hsa.ne' hsas.ne'] at h
    rw [Real.log_div hsas.ne' hsa.ne']
    linarith
  refine le_trans ?_ hlog
  rw [show 1 - Real.sin a / Real.sin (a + s) = (Real.sin (a + s) - Real.sin a) / Real.sin (a + s) by
    field_simp]
  rw [le_div_iff₀ hsas]
  have hP : 0 ≤ Real.sin s * (2 / π * d) := by positivity
  have : 2 / π * Real.sin s * d = Real.sin s * (2 / π * d) := by ring
  nlinarith

end QOU.Knot.WhiteheadInner
