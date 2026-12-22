import QOU.Transcendental.MathlibExt.GaussianTiltedSum
import QOU.Transcendental.MathlibExt.GaussianThetaBound

/-!
# `GaussianTiltedSum`, step 2 of 5: `summable_tilted_gaussian`

Split from `QOU.Transcendental.MathlibExt.GaussianTiltedSum` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 summable_tilted_gaussian
-/


namespace MathlibExt

open Real


/-- The tilted family is summable over `ℤ`. -/
theorem summable_tilted_gaussian {a L : ℝ} (ha : 0 < a) :
    Summable (fun n : ℤ => Real.exp (-a * (n : ℝ) ^ 2 + 2 * L * (n : ℝ))) := by
  have hfun : (fun n : ℤ => Real.exp (-a * (n : ℝ) ^ 2 + 2 * L * (n : ℝ)))
      = fun n : ℤ => Real.exp (L ^ 2 / a)
          * Real.exp (-a * ((n : ℝ) - L / a) ^ 2) := by
    funext n
    exact exp_quadratic_eq (ne_of_gt ha)
  rw [hfun]
  exact ((hasSum_gaussian_theta_real a (L / a) ha).mul_left _).summable


end MathlibExt
