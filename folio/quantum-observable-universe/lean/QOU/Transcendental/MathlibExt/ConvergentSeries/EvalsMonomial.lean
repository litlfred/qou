import QOU.Transcendental.MathlibExt.ConvergentSeries.Evals

/-!
# The value of a monomial

Archimedean step: T3 evals_monomial
-/

set_option autoImplicit false

namespace ConvergentSeries

open PowerSeries

theorem evals_monomial (ρ : ℝ) (κ c : ℂ) (k : ℕ) : Evals ρ κ (C c * X ^ k) (‖c‖ * ρ ^ k) (c * κ ^ k) := by
  have z : ∀ n, n ≠ k → coeff n (C c * X ^ k) = 0 := fun n hn => by
    rw [coeff_C_mul, coeff_X_pow, if_neg hn, mul_zero]
  have o : coeff k (C c * X ^ k) = c := by rw [coeff_C_mul, coeff_X_pow, if_pos rfl, mul_one]
  refine ⟨⟨_, le_rfl, ?_⟩, ?_⟩
  · have := hasSum_single (f := fun n => ‖coeff n (C c * X ^ k)‖ * ρ ^ n) k fun n hn => by simp only [z n hn]; simp
    simpa only [o] using this
  · have := hasSum_single (f := fun n => coeff n (C c * X ^ k) * κ ^ n) k fun n hn => by simp only [z n hn]; simp
    simpa only [o] using this

end ConvergentSeries
