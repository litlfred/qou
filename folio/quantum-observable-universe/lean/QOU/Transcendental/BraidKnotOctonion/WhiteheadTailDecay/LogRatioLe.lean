import QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay.Jordan

/-!
# `WhiteheadTailDecay`, step 2 of 17: `log_ratio_le`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadTailDecay.lean`.

Archimedean step: T3 log_ratio_le
-/

namespace QOU.Knot.WhiteheadInner
open Real QOU.Knot.FigureEightVolume

/-- The `v`-derivative of `g` is a log-sine ratio, and it is controlled linearly:
for `a = v/2 ≥ a* = π/2 − s/2`, `log(sin(a+s)/sin a) ≤ −(2/π) sin s (a − a*)`. -/
theorem log_ratio_le {a s : ℝ} (hs0 : 0 ≤ s) (hsπ : s ≤ π)
    (ha1 : π / 2 - s / 2 ≤ a) (ha2 : a < π - s) :
    Real.log (2 * Real.sin (a + s)) - Real.log (2 * Real.sin a)
      ≤ -(2 / π * Real.sin s * (a - (π / 2 - s / 2))) := by
  have hpi := Real.pi_pos
  have hsa : 0 < Real.sin a := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hsas : 0 < Real.sin (a + s) := Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hsa1 : Real.sin a ≤ 1 := Real.sin_le_one a
  have hss : 0 ≤ Real.sin s := Real.sin_nonneg_of_nonneg_of_le_pi hs0 hsπ
  have hsh : 0 ≤ Real.sin (s / 2) := Real.sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith)
  have hch : Real.cos (s / 2) ≤ 1 := Real.cos_le_one _
  have hss2 : Real.sin s ≤ 2 * Real.sin (s / 2) := by
    have h2 := Real.sin_two_mul (s / 2)
    rw [show 2 * (s / 2) = s by ring] at h2
    rw [h2]
    nlinarith
  -- sum to product
  have hdiff : Real.sin (a + s) - Real.sin a = 2 * Real.sin (s / 2) * Real.cos (a + s / 2) := by
    rw [Real.sin_sub_sin]
    rw [show (a + s - a) / 2 = s / 2 by ring, show (a + s + a) / 2 = a + s / 2 by ring]
  have hcos : Real.cos (a + s / 2) = -Real.sin (a - (π / 2 - s / 2)) := by
    rw [show a + s / 2 = (a - (π / 2 - s / 2)) + π / 2 by ring, Real.cos_add_pi_div_two]
  have hJ := jordan (t := a - (π / 2 - s / 2)) (by linarith) (by linarith)
  set d := a - (π / 2 - s / 2) with hd
  have hd0 : 0 ≤ d := by linarith
  have hnum : Real.sin (a + s) - Real.sin a ≤ -(Real.sin s * (2 / π * d)) := by
    rw [hdiff, hcos]
    have h1 : 0 ≤ 2 / π * d := by positivity
    nlinarith [mul_le_mul_of_nonneg_left hJ hsh, mul_le_mul_of_nonneg_right hss2 h1]
  rw [← Real.log_div (by positivity) (by positivity)]
  have hratio : 2 * Real.sin (a + s) / (2 * Real.sin a) = Real.sin (a + s) / Real.sin a := by
    field_simp
  rw [hratio]
  refine le_trans (Real.log_le_sub_one_of_pos (by positivity)) ?_
  rw [div_sub_one hsa.ne', div_le_iff₀ hsa]
  have hP : 0 ≤ Real.sin s * (2 / π * d) := by positivity
  nlinarith

end QOU.Knot.WhiteheadInner
