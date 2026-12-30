import QOU.Transcendental.MathlibExt.DiagonalOperator.QFourierSummable

/-!
# The Sobolev constant of the `q`-Fourier model

Archimedean step: T2 hasSum_const
-/

set_option autoImplicit false

namespace MathlibExt.DiagonalOperator.QFourier

/-- The constant of the Sobolev bound: its series converges, and folds to twice a series over `k ≥ 1`. -/
theorem hasSum_const {q : ℝ} (hq : 1 < q) :
    HasSum (fun k : ℤ => (1 + qn q k ^ 2)⁻¹) (1 + 2 * ∑' n : ℕ, (1 + qn q (n + 1 : ℕ) ^ 2)⁻¹) := by
  have h := (summable_nat hq).hasSum
  generalize ∑' n : ℕ, (1 + qn q (n + 1 : ℕ) ^ 2)⁻¹ = S at h ⊢
  have h2 : HasSum (fun n : ℕ => (1 + qn q (-((n : ℤ) + 1)) ^ 2)⁻¹) S := by
    rw [show (fun n : ℕ => (1 + qn q (-((n : ℤ) + 1)) ^ 2)⁻¹) = fun n : ℕ => (1 + qn q (n + 1 : ℕ) ^ 2)⁻¹ from
      funext fun n => by rw [qn_neg, Nat.cast_succ]]
    exact h
  have h1 : HasSum (fun n : ℕ => (1 + qn q ((n : ℤ) + 1) ^ 2)⁻¹) S := by
    rw [show (fun n : ℕ => (1 + qn q ((n : ℤ) + 1) ^ 2)⁻¹) = fun n : ℕ => (1 + qn q (n + 1 : ℕ) ^ 2)⁻¹ from
      funext fun n => by rw [Nat.cast_succ]]
    exact h
  have e : 1 + 2 * S = S + (1 + qn q 0 ^ 2)⁻¹ + S := by
    rw [qn_zero, zero_pow two_ne_zero, add_zero, inv_one]; ring
  rw [e]
  exact HasSum.of_add_one_of_neg_add_one (f := fun k : ℤ => (1 + qn q k ^ 2)⁻¹) h1 h2

end MathlibExt.DiagonalOperator.QFourier
