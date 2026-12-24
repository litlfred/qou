import Mathlib.Analysis.SpecialFunctions.Trigonometric.Cotangent

/-!
# The Mittag-Leffler series of the cotangent at a real point

For `0 < y < 1`, `1/y - π cot(π y) = ∑_{n ≥ 1} 2y/(n² - y²)`, from Mathlib's complex series.

Archimedean step: T2 Real.hasSum_one_div_sub_cot
-/

namespace Real

open Complex

/-- The Mittag-Leffler series at a real point of `(0,1)`. -/
theorem hasSum_one_div_sub_cot {y : ℝ} (h0 : 0 < y) (h1 : y < 1) :
    HasSum (fun n : ℕ => 2 * y / (((n : ℝ) + 1) ^ 2 - y ^ 2)) (1 / y - π * Real.cot (π * y)) := by
  have hzc : (y : ℂ) ∈ integerComplement := by
    rintro ⟨n, hn⟩
    have hn' : (n : ℝ) = y := by exact_mod_cast hn
    have a : (0 : ℤ) < n := by exact_mod_cast hn' ▸ h0
    have b : n < (1 : ℤ) := by exact_mod_cast hn' ▸ h1
    omega
  have hs := (Summable_cotTerm hzc).hasSum
  rw [← cot_series_rep' hzc] at hs
  have hterm : ∀ n : ℕ, (1 / ((y : ℂ) - ((n : ℂ) + 1)) + 1 / ((y : ℂ) + ((n : ℂ) + 1))) =
      ((-(2 * y / (((n : ℝ) + 1) ^ 2 - y ^ 2)) : ℝ) : ℂ) := by
    intro n
    have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
    have a1 : y - ((n : ℝ) + 1) ≠ 0 := by intro h; linarith
    have a2 : y + ((n : ℝ) + 1) ≠ 0 := by positivity
    have a3 : ((n : ℝ) + 1) ^ 2 - y ^ 2 ≠ 0 := by nlinarith
    have : 1 / (y - ((n : ℝ) + 1)) + 1 / (y + ((n : ℝ) + 1)) =
        -(2 * y / (((n : ℝ) + 1) ^ 2 - y ^ 2)) := by
      field_simp; ring
    exact_mod_cast this
  have hval : (π : ℂ) * Complex.cot ((π : ℂ) * y) - 1 / y =
      ((π * Real.cot (π * y) - 1 / y : ℝ) : ℂ) := by push_cast; rfl
  rw [hval] at hs
  have hs' : HasSum (fun n : ℕ => ((-(2 * y / (((n : ℝ) + 1) ^ 2 - y ^ 2)) : ℝ) : ℂ))
      ((π * Real.cot (π * y) - 1 / y : ℝ) : ℂ) := by
    simpa only [hterm] using hs
  have := (Complex.hasSum_ofReal.1 hs').neg
  simpa using this

end Real
