import QOU.Transcendental.MathlibExt.GaussianTiltedSum.SummableTiltedGaussian
import QOU.Transcendental.MathlibExt.GaussianThetaBound

/-!
# `GaussianTiltedSum`, step 3 of 5: `abs_tsum_tilted_gaussian_sub_le`

Split from `QOU.Transcendental.MathlibExt.GaussianTiltedSum` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 abs_tsum_tilted_gaussian_sub_le
-/


namespace MathlibExt

open Real


/-- **The tilted sum equals the tilted integral**, up to the same
exponentially small relative error as the untilted one.

`e^{L²/a}·√(π/a)` is exactly `∫_ℝ e^{−ax² + 2Lx} dx`, so this says the tilted
Laplace sum is its tilted Laplace integral — which is the statement the
constant `c_σ` is read off from. -/
theorem abs_tsum_tilted_gaussian_sub_le {a L : ℝ} (ha : 0 < a) :
    |(∑' n : ℤ, Real.exp (-a * (n : ℝ) ^ 2 + 2 * L * (n : ℝ)))
        - Real.exp (L ^ 2 / a) * Real.sqrt (π / a)|
      ≤ Real.exp (L ^ 2 / a) * Real.sqrt (π / a)
        * (2 * Real.exp (-(π ^ 2 / a)) / (1 - Real.exp (-(π ^ 2 / a)))) := by
  have hfun : (fun n : ℤ => Real.exp (-a * (n : ℝ) ^ 2 + 2 * L * (n : ℝ)))
      = fun n : ℤ => Real.exp (L ^ 2 / a)
          * Real.exp (-a * ((n : ℝ) - L / a) ^ 2) := by
    funext n
    exact exp_quadratic_eq (ne_of_gt ha)
  rw [hfun, tsum_mul_left]
  have hbase := abs_tsum_gaussian_sub_sqrt_le a (L / a) ha
  have hE : (0 : ℝ) < Real.exp (L ^ 2 / a) := Real.exp_pos _
  have hsplit : Real.exp (L ^ 2 / a)
        * (∑' n : ℤ, Real.exp (-a * ((n : ℝ) - L / a) ^ 2))
      - Real.exp (L ^ 2 / a) * Real.sqrt (π / a)
      = Real.exp (L ^ 2 / a)
        * ((∑' n : ℤ, Real.exp (-a * ((n : ℝ) - L / a) ^ 2))
           - Real.sqrt (π / a)) := by ring
  rw [hsplit, abs_mul, abs_of_pos hE]
  calc Real.exp (L ^ 2 / a)
        * |(∑' n : ℤ, Real.exp (-a * ((n : ℝ) - L / a) ^ 2)) - Real.sqrt (π / a)|
      ≤ Real.exp (L ^ 2 / a)
        * (Real.sqrt (π / a)
           * (2 * Real.exp (-(π ^ 2 / a)) / (1 - Real.exp (-(π ^ 2 / a))))) :=
        mul_le_mul_of_nonneg_left hbase hE.le
    _ = Real.exp (L ^ 2 / a) * Real.sqrt (π / a)
        * (2 * Real.exp (-(π ^ 2 / a)) / (1 - Real.exp (-(π ^ 2 / a)))) := by
        ring


end MathlibExt
