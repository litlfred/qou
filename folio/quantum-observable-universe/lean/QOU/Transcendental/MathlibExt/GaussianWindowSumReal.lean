/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.

Archimedean step: T2 abs_sum_Icc_tilted_sub_le (the tilted Gaussian window sum).
-/
import MathlibExt.GaussianWindowSum
import QOU.Transcendental.MathlibExt.GaussianTiltedSum
import QOU.Transcendental.MathlibExt.GaussianTiltedSum.TsumTiltedGaussianPos
import QOU.Transcendental.MathlibExt.GaussianTailBound

/-!
# The Tilted Gaussian Over a Finite Window

Combines `GaussianTiltedSum` and `GaussianTailBound` to bound the discrepancy between the finite
symmetric window sum `∑_{|n| ≤ W} e^{-a n² + 2 L n}` and the whole-line Gaussian closed form
`e^{L²/a} √(π/a)` with the Poisson/theta error and the finite-window tail kept separate:

`|∑_{|n| ≤ W} e^{-a n² + 2 L n} - e^{L²/a} √(π/a)| ≤ e^{L²/a} · (√(π/a) · (theta error) + tail)`.

-- Ref: [leitner2026]
-/

set_option autoImplicit false

namespace MathlibExt

open Real

/-- The window sum of the tilted family, refactored through the shift. -/
theorem sum_Icc_tilted_eq {a L : ℝ} (ha : a ≠ 0) (W : ℕ) :
    (∑ n ∈ Finset.Icc (-(W : ℤ)) (W : ℤ),
        Real.exp (-a * (n : ℝ) ^ 2 + 2 * L * (n : ℝ)))
      = Real.exp (L ^ 2 / a)
        * ∑ n ∈ Finset.Icc (-(W : ℤ)) (W : ℤ),
            Real.exp (-a * ((n : ℝ) - L / a) ^ 2) := by
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl fun n _ => exp_quadratic_eq ha

/-- **The window sum against the closed form.** Both errors explicit and kept apart. -/
theorem abs_sum_Icc_tilted_sub_le {a L : ℝ} (ha : 0 < a) (W : ℕ) :
    |(∑ n ∈ Finset.Icc (-(W : ℤ)) (W : ℤ),
        Real.exp (-a * (n : ℝ) ^ 2 + 2 * L * (n : ℝ)))
        - Real.exp (L ^ 2 / a) * Real.sqrt (π / a)|
      ≤ Real.exp (L ^ 2 / a)
        * (Real.sqrt (π / a)
             * (2 * Real.exp (-(π ^ 2 / a)) / (1 - Real.exp (-(π ^ 2 / a))))
           + Real.exp (a * (L / a) ^ 2)
             * Real.exp (-a * ((W : ℝ) + 1) ^ 2 / 4)
             * (1 + 2 * Real.exp (-a / 4) / (1 - Real.exp (-a / 4)))) := by
  have hE : (0 : ℝ) < Real.exp (L ^ 2 / a) := Real.exp_pos _
  rw [sum_Icc_tilted_eq (ne_of_gt ha) W]
  have hfac : Real.exp (L ^ 2 / a)
        * (∑ n ∈ Finset.Icc (-(W : ℤ)) (W : ℤ),
            Real.exp (-a * ((n : ℝ) - L / a) ^ 2))
        - Real.exp (L ^ 2 / a) * Real.sqrt (π / a)
      = Real.exp (L ^ 2 / a)
        * ((∑ n ∈ Finset.Icc (-(W : ℤ)) (W : ℤ),
              Real.exp (-a * ((n : ℝ) - L / a) ^ 2)) - Real.sqrt (π / a)) := by
    ring
  rw [hfac, abs_mul, abs_of_pos hE]
  refine mul_le_mul_of_nonneg_left ?_ hE.le
  have hsumm := (hasSum_gaussian_theta_real a (L / a) ha).summable
  have hle : (∑ n ∈ Finset.Icc (-(W : ℤ)) (W : ℤ),
        Real.exp (-a * ((n : ℝ) - L / a) ^ 2))
      ≤ ∑' n : ℤ, Real.exp (-a * ((n : ℝ) - L / a) ^ 2) :=
    hsumm.sum_le_tsum _ (fun _ _ => (Real.exp_pos _).le)
  have htail := tsum_gaussian_sub_sum_Icc_le (a := a) (c := L / a) ha W
  have hbase := abs_tsum_gaussian_sub_sqrt_le a (L / a) ha
  have hb := abs_le.mp hbase
  rw [abs_le]
  constructor
  · linarith [hb.1, htail]
  · have hnn : (0 : ℝ) ≤ Real.exp (a * (L / a) ^ 2)
        * Real.exp (-a * ((W : ℝ) + 1) ^ 2 / 4)
        * (1 + 2 * Real.exp (-a / 4) / (1 - Real.exp (-a / 4))) := by
      have hσ1 : Real.exp (-a / 4) < 1 := by
        rw [Real.exp_lt_one_iff]; linarith
      have hσ0 : 0 < Real.exp (-a / 4) := Real.exp_pos _
      have : (0 : ℝ) < 1 - Real.exp (-a / 4) := by linarith
      positivity
    linarith [hb.2, hle]

end MathlibExt
