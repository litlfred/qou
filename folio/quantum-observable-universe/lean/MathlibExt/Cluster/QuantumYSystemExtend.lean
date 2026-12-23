import MathlibExt.Cluster.QuantumYSystemPeriodic

/-!
# A Y-system of finite type is determined by one period

work in progress
-/

set_option autoImplicit false

namespace MathlibExt.Cluster.QuantumYSystem

open QuantumMutation QuantumRankTwo

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-! ### Lemma 3.9 for one window: the first and the last term need not be units -/

section Window

variable {q p : R}

theorem window_one (hqp : q * p = 1) {y₀ y₅ : A} {y₁ y₂ y₃ y₄ : Aˣ}
    (L : LaurentPair (q ^ 2) (p ^ 2) (y₂ : A) (y₂⁻¹ : Aˣ) (y₃ : A) (y₃⁻¹ : Aˣ))
    (h₁ : y₀ * y₂ = 1 + q • (y₁ : A)) (h₂ : (y₁ : A) * y₃ = 1 + q • (y₂ : A))
    (h₃ : (y₂ : A) * y₄ = 1 + q • (y₃ : A)) (h₄ : (y₃ : A) * y₅ = 1 + q • (y₄ : A)) : y₅ = y₀ := by
  have e₅ : y₅ = (y₃⁻¹ : Aˣ) * (1 + q • (y₄ : A)) := by rw [← h₄, Units.inv_mul_cancel_left]
  have e₀ : y₀ = (1 + q • (y₁ : A)) * (y₂⁻¹ : Aˣ) := by rw [← h₁, Units.mul_inv_cancel_right]
  rw [e₅, e₀, next_eq h₃, prev_eq h₂]
  exact core_one hqp L

theorem window_two (hqp : q * p = 1) {y₀ y₆ : A} {y₁ y₂ y₃ y₄ y₅ : Aˣ}
    (L : LaurentPair (q ^ 4) (p ^ 4) (y₂ : A) (y₂⁻¹ : Aˣ) (y₃ : A) (y₃⁻¹ : Aˣ))
    (h₁ : y₀ * y₂ = 1 + q ^ 2 • (y₁ : A))
    (h₂ : (y₁ : A) * y₃ = (1 + q • (y₂ : A)) * (1 + q ^ 3 • (y₂ : A)))
    (h₃ : (y₂ : A) * y₄ = 1 + q ^ 2 • (y₃ : A))
    (h₄ : (y₃ : A) * y₅ = (1 + q • (y₄ : A)) * (1 + q ^ 3 • (y₄ : A)))
    (h₅ : (y₄ : A) * y₆ = 1 + q ^ 2 • (y₅ : A)) : y₆ = y₀ := by
  have e₀ : y₀ = (1 + q ^ 2 • (y₁ : A)) * (y₂⁻¹ : Aˣ) := by
    rw [← h₁, Units.mul_inv_cancel_right]
  have hx := core_two hqp L (next_eq h₃)
  rw [← prev_eq h₂, ← e₀, ← next_eq h₄, ← h₅] at hx
  exact y₄.isUnit.mul_left_cancel hx.symm

theorem window_three (hqp : q * p = 1) {y₀ y₈ : A} {y₁ y₂ y₃ y₄ y₅ y₆ y₇ : Aˣ}
    (L : LaurentPair (q ^ 6) (p ^ 6) (y₄ : A) (y₄⁻¹ : Aˣ) (y₅ : A) (y₅⁻¹ : Aˣ))
    (h₁ : y₀ * y₂ = 1 + q ^ 3 • (y₁ : A))
    (h₂ : (y₁ : A) * y₃ = (1 + q • (y₂ : A)) * (1 + q ^ 3 • (y₂ : A)) * (1 + q ^ 5 • (y₂ : A)))
    (h₃ : (y₂ : A) * y₄ = 1 + q ^ 3 • (y₃ : A))
    (h₄ : (y₃ : A) * y₅ = (1 + q • (y₄ : A)) * (1 + q ^ 3 • (y₄ : A)) * (1 + q ^ 5 • (y₄ : A)))
    (h₅ : (y₄ : A) * y₆ = 1 + q ^ 3 • (y₅ : A))
    (h₆ : (y₅ : A) * y₇ = (1 + q • (y₆ : A)) * (1 + q ^ 3 • (y₆ : A)) * (1 + q ^ 5 • (y₆ : A)))
    (h₇ : (y₆ : A) * y₈ = 1 + q ^ 3 • (y₇ : A)) : y₈ = y₀ := by
  have hf := core_three_forward hqp L (next_eq h₅)
  rw [← next_eq h₆, ← h₇] at hf
  have hz := y₆.isUnit.mul_left_cancel hf
  have hb := core_three_backward hqp L (prev_eq h₄) (prev_eq h₃)
  rw [hz, ← h₂] at hb
  have h1 : y₈ * (y₂ : A) = 1 + q ^ 3 • (y₁ : A) := by
    apply y₃.isUnit.mul_right_cancel
    rw [hb, add_mul, one_mul, smul_mul_assoc]
  rw [← h₁] at h1
  exact y₂.isUnit.mul_right_cancel h1

end Window

end MathlibExt.Cluster.QuantumYSystem
