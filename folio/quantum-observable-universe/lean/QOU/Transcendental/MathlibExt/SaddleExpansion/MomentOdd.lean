import QOU.Transcendental.MathlibExt.SaddleExpansion.Moment

/-!
# The odd Gaussian moments vanish

Bean qou-vlow. So the saddle point expansion has only half-integer powers.

Archimedean step: T3 moment_odd
-/

set_option autoImplicit false

namespace GaussianSaddle

open MeasureTheory

/-- The odd moments vanish. -/
theorem moment_odd (k : ℕ) : moment (2 * k + 1) = 0 := by
  have h := integral_neg_eq_self (fun x : ℝ => x ^ (2 * k + 1) * Real.exp (-x ^ 2)) volume
  have h2 : ∀ x : ℝ, (-x) ^ (2 * k + 1) * Real.exp (-(-x) ^ 2)
      = -(x ^ (2 * k + 1) * Real.exp (-x ^ 2)) := fun x => by
    rw [Odd.neg_pow ⟨k, rfl⟩, neg_sq, neg_mul]
  simp only [h2, integral_neg] at h
  unfold moment
  linarith

end GaussianSaddle
