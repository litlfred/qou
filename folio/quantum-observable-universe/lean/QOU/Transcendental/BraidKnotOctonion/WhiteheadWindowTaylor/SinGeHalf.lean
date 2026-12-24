import QOU.Transcendental.BraidKnotOctonion.WhiteheadOuterGaussianWindow

/-!
# `WhiteheadWindowTaylor`, step 1 of 16: `sin_ge_half`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadWindowTaylor` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadWindowTaylor.lean`.

Archimedean step: T3 sin_ge_half
-/

namespace QOU.Knot.WhiteheadInner

open Real

theorem sin_ge_half {t : ℝ} (h1 : π / 6 ≤ t) (h2 : t ≤ 5 * π / 6) : 1 / 2 ≤ Real.sin t := by
  have hpi := Real.pi_pos
  rcases le_total t (π / 2) with h | h
  · rw [← Real.sin_pi_div_six]
    exact Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith) h h1
  · rw [← Real.sin_pi_sub, ← Real.sin_pi_div_six]
    exact Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith) (by linarith) (by linarith)

end QOU.Knot.WhiteheadInner
