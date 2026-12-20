import QOU.Transcendental.MathlibExt.Polylog.Clausen.ImPolylogOddExp

/-!
# `Clausen`, step 11 of 15: `summable_clausenTwo`

Split from `QOU.Transcendental.MathlibExt.Polylog.Clausen` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Clausen.lean`.

Archimedean step: T2 summable_clausenTwo
-/

namespace Polylog.Clausen
open Real Set
open scoped Nat

/-! ### The Clausen function `Cl₂` -/

/-- The Clausen function `Cl₂(θ) = Σ_{n≥1} sin(nθ)/n²` (the `n = 0` term is `0`). -/
noncomputable def clausenTwo (θ : ℝ) : ℝ :=
  ∑' n : ℕ, Real.sin (n * θ) / (n : ℝ) ^ 2

/-- The Clausen series `Σ sin(nθ)/n²` converges (absolutely) for every real `θ`. -/
theorem summable_clausenTwo (θ : ℝ) :
    Summable (fun n : ℕ => Real.sin (n * θ) / (n : ℝ) ^ 2) := by
  refine Summable.of_norm_bounded (Real.summable_one_div_nat_pow.2 one_lt_two) (fun n => ?_)
  rw [norm_div, Real.norm_eq_abs, Real.norm_eq_abs, abs_pow, Nat.abs_cast]
  exact div_le_div_of_nonneg_right (Real.abs_sin_le_one _) (by positivity)

end Polylog.Clausen
