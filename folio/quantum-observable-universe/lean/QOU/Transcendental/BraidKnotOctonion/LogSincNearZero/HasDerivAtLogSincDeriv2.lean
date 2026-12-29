import QOU.Transcendental.BraidKnotOctonion.LogSincNearZero.AbsLogSincDeriv2Le

/-!
# `LogSincNearZero`, step 10 of 12: `hasDerivAt_logSinc_deriv2`

Split from `QOU.Transcendental.BraidKnotOctonion.LogSincNearZero` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LogSincNearZero.lean`.

Archimedean step: T3 hasDerivAt_logSinc_deriv2
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-! ### `logSinc″` is antitone — the last hypothesis the composite rule needs -/

/-- `logSinc‴ x = −2/x³ + 2·cos x/sin³x` on `(0, π)`. -/
theorem hasDerivAt_logSinc_deriv2 {x : ℝ} (hx : 0 < x) (hxpi : x < π) :
    HasDerivAt (fun y : ℝ => 1 / y ^ 2 - 1 / Real.sin y ^ 2)
      (-(2 / x ^ 3) + 2 * Real.cos x / Real.sin x ^ 3) x := by
  have hsin : 0 < Real.sin x := Real.sin_pos_of_pos_of_lt_pi hx hxpi
  have h1 : HasDerivAt (fun y : ℝ => 1 / y ^ 2) (-(2 / x ^ 3)) x := by
    have hx2 : HasDerivAt (fun y : ℝ => y ^ 2) (2 * x) x := by
      have h := (hasDerivAt_id x).pow 2; norm_num at h; convert h using 1
      all_goals try (funext _; rfl)
    have h := hx2.inv (by positivity)
    simp only [one_div]
    convert h using 1
    field_simp
  have h2 : HasDerivAt (fun y : ℝ => 1 / Real.sin y ^ 2)
      (-(2 * Real.cos x / Real.sin x ^ 3)) x := by
    have hs2 : HasDerivAt (fun y : ℝ => Real.sin y ^ 2)
        (2 * Real.sin x * Real.cos x) x := by
      have h := (Real.hasDerivAt_sin x).pow 2
      norm_num at h
      convert h using 1
      all_goals try (funext _; rfl)
    have h := hs2.inv (by positivity)
    simp only [one_div]
    convert h using 1
    field_simp
  have h := h1.sub h2
  convert h using 1
  ring

end QOU.Knot.FigureEightVolume
