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

/-! ### Closing the window -/

theorem cancel (hqp : q * p = 1) (n : ℕ) {a b : A} (h : 1 + q ^ n • a = 1 + q ^ n • b) : a = b := by
  have h1 := congrArg (p ^ n • ·) (add_left_cancel h)
  simpa only [smul_smul, ← mul_pow, mul_comm p, hqp, one_pow, one_smul] using h1

theorem wrap_one (hqp : q * p = 1) {y0 y1 y2 y3 y4 f g : Aˣ}
    (L : LaurentPair (q ^ 2) (p ^ 2) (y1 : A) (y1⁻¹ : Aˣ) (y2 : A) (y2⁻¹ : Aˣ))
    (L' : LaurentPair (q ^ 2) (p ^ 2) (y2 : A) (y2⁻¹ : Aˣ) (y3 : A) (y3⁻¹ : Aˣ))
    (hf : (f : A) = 1 + q • (y0 : A)) (hg : (g : A) = 1 + q • (y4 : A))
    (h1 : (y0 : A) * y2 = 1 + q • (y1 : A)) (h2 : (y1 : A) * y3 = 1 + q • (y2 : A))
    (h3 : (y2 : A) * y4 = 1 + q • (y3 : A)) :
    (y4 : A) * y1 = f ∧ (y3 : A) * y0 = g := by
  have hA : (y4 : A) = f * (y1⁻¹ : Aˣ) :=
    window_one hqp L (by rw [Units.inv_mul_cancel_right, hf]) h1 h2 h3
  have hB : ((y3⁻¹ : Aˣ) : A) * g = y0 :=
    window_one hqp L' h1 h2 h3 (by rw [Units.mul_inv_cancel_left, hg])
  exact ⟨by rw [hA, Units.inv_mul_cancel_right], by rw [← hB, Units.mul_inv_cancel_left]⟩

theorem wrap_two_even (hqp : q * p = 1) {y0 y1 y2 y3 y4 y5 f g : Aˣ}
    (L : LaurentPair (q ^ 4) (p ^ 4) (y1 : A) (y1⁻¹ : Aˣ) (y2 : A) (y2⁻¹ : Aˣ))
    (L' : LaurentPair (q ^ 4) (p ^ 4) (y3 : A) (y3⁻¹ : Aˣ) (y4 : A) (y4⁻¹ : Aˣ))
    (hf : (f : A) = 1 + q ^ 2 • (y0 : A))
    (hg : (g : A) = (1 + q • (y5 : A)) * (1 + q ^ 3 • (y5 : A)))
    (h1 : (y0 : A) * y2 = (1 + q • (y1 : A)) * (1 + q ^ 3 • (y1 : A)))
    (h2 : (y1 : A) * y3 = 1 + q ^ 2 • (y2 : A))
    (h3 : (y2 : A) * y4 = (1 + q • (y3 : A)) * (1 + q ^ 3 • (y3 : A)))
    (h4 : (y3 : A) * y5 = 1 + q ^ 2 • (y4 : A)) :
    (y5 : A) * y1 = f ∧ (y4 : A) * y0 = g := by
  have hA : (y5 : A) = f * (y1⁻¹ : Aˣ) := window_two hqp L
    (by rw [Units.inv_mul_cancel_right, hf]) h1 h2 h3 h4
  have hA' : (y5 : A) * y1 = f := by rw [hA, Units.inv_mul_cancel_right]
  refine ⟨hA', ?_⟩
  let e : Aˣ := y4⁻¹ * g
  have he : (y4 : A) * e = g := by
    rw [← Units.val_mul]; exact congrArg _ (mul_inv_cancel_left _ _)
  have hw := window_two hqp (y₀ := (y1 : A)) (y₆ := (y5⁻¹ : Aˣ) * (1 + q ^ 2 • (e : A))) L'
    h2 h3 h4 (he.trans hg) (Units.mul_inv_cancel_left _ _)
  have h1 : (y5 : A) * y1 = 1 + q ^ 2 • (e : A) := by rw [← hw, Units.mul_inv_cancel_left]
  rw [hA', hf] at h1
  rw [cancel hqp 2 h1, he]

theorem wrap_two_odd (hqp : q * p = 1) {y0 y1 y2 y3 y4 y5 f g : Aˣ}
    (L : LaurentPair (q ^ 4) (p ^ 4) (y2 : A) (y2⁻¹ : Aˣ) (y3 : A) (y3⁻¹ : Aˣ))
    (L' : LaurentPair (q ^ 4) (p ^ 4) (y0 : A) (y0⁻¹ : Aˣ) (y1 : A) (y1⁻¹ : Aˣ))
    (hf : (f : A) = (1 + q • (y0 : A)) * (1 + q ^ 3 • (y0 : A)))
    (hg : (g : A) = 1 + q ^ 2 • (y5 : A))
    (h1 : (y0 : A) * y2 = 1 + q ^ 2 • (y1 : A))
    (h2 : (y1 : A) * y3 = (1 + q • (y2 : A)) * (1 + q ^ 3 • (y2 : A)))
    (h3 : (y2 : A) * y4 = 1 + q ^ 2 • (y3 : A))
    (h4 : (y3 : A) * y5 = (1 + q • (y4 : A)) * (1 + q ^ 3 • (y4 : A))) :
    (y5 : A) * y1 = f ∧ (y4 : A) * y0 = g := by
  have hB : ((y4⁻¹ : Aˣ) : A) * g = y0 := window_two hqp L
    h1 h2 h3 h4 (by rw [Units.mul_inv_cancel_left, hg])
  have hB' : (y4 : A) * y0 = g := by rw [← hB, Units.mul_inv_cancel_left]
  refine ⟨?_, hB'⟩
  let e : Aˣ := f * y1⁻¹
  have he : (e : A) * y1 = f := by
    rw [← Units.val_mul]; exact congrArg _ (inv_mul_cancel_right _ _)
  have hw := window_two hqp (y₀ := (1 + q ^ 2 • (e : A)) * (y0⁻¹ : Aˣ)) L'
    (Units.inv_mul_cancel_right _ _) (he.trans hf) h1 h2 h3
  have h1 : (y4 : A) * y0 = 1 + q ^ 2 • (e : A) := by rw [hw, Units.inv_mul_cancel_right]
  rw [hB', hg] at h1
  rw [cancel hqp 2 h1, he]

theorem wrap_three_even (hqp : q * p = 1) {y0 y1 y2 y3 y4 y5 y6 y7 f g : Aˣ}
    (L : LaurentPair (q ^ 6) (p ^ 6) (y3 : A) (y3⁻¹ : Aˣ) (y4 : A) (y4⁻¹ : Aˣ))
    (L' : LaurentPair (q ^ 6) (p ^ 6) (y5 : A) (y5⁻¹ : Aˣ) (y6 : A) (y6⁻¹ : Aˣ))
    (hf : (f : A) = 1 + q ^ 3 • (y0 : A))
    (hg : (g : A) = (1 + q • (y7 : A)) * (1 + q ^ 3 • (y7 : A)) * (1 + q ^ 5 • (y7 : A)))
    (h1 : (y0 : A) * y2 = (1 + q • (y1 : A)) * (1 + q ^ 3 • (y1 : A)) * (1 + q ^ 5 • (y1 : A)))
    (h2 : (y1 : A) * y3 = 1 + q ^ 3 • (y2 : A))
    (h3 : (y2 : A) * y4 = (1 + q • (y3 : A)) * (1 + q ^ 3 • (y3 : A)) * (1 + q ^ 5 • (y3 : A)))
    (h4 : (y3 : A) * y5 = 1 + q ^ 3 • (y4 : A))
    (h5 : (y4 : A) * y6 = (1 + q • (y5 : A)) * (1 + q ^ 3 • (y5 : A)) * (1 + q ^ 5 • (y5 : A)))
    (h6 : (y5 : A) * y7 = 1 + q ^ 3 • (y6 : A)) :
    (y7 : A) * y1 = f ∧ (y6 : A) * y0 = g := by
  have hA : (y7 : A) = f * (y1⁻¹ : Aˣ) := window_three hqp L
    (by rw [Units.inv_mul_cancel_right, hf]) h1 h2 h3 h4 h5 h6
  have hA' : (y7 : A) * y1 = f := by rw [hA, Units.inv_mul_cancel_right]
  refine ⟨hA', ?_⟩
  let e : Aˣ := y6⁻¹ * g
  have he : (y6 : A) * e = g := by
    rw [← Units.val_mul]; exact congrArg _ (mul_inv_cancel_left _ _)
  have hw := window_three hqp (y₀ := (y1 : A)) (y₈ := (y7⁻¹ : Aˣ) * (1 + q ^ 3 • (e : A))) L'
    h2 h3 h4 h5 h6 (he.trans hg) (Units.mul_inv_cancel_left _ _)
  have h1 : (y7 : A) * y1 = 1 + q ^ 3 • (e : A) := by rw [← hw, Units.mul_inv_cancel_left]
  rw [hA', hf] at h1
  rw [cancel hqp 3 h1, he]

theorem wrap_three_odd (hqp : q * p = 1) {y0 y1 y2 y3 y4 y5 y6 y7 f g : Aˣ}
    (L : LaurentPair (q ^ 6) (p ^ 6) (y4 : A) (y4⁻¹ : Aˣ) (y5 : A) (y5⁻¹ : Aˣ))
    (L' : LaurentPair (q ^ 6) (p ^ 6) (y2 : A) (y2⁻¹ : Aˣ) (y3 : A) (y3⁻¹ : Aˣ))
    (hf : (f : A) = (1 + q • (y0 : A)) * (1 + q ^ 3 • (y0 : A)) * (1 + q ^ 5 • (y0 : A)))
    (hg : (g : A) = 1 + q ^ 3 • (y7 : A))
    (h1 : (y0 : A) * y2 = 1 + q ^ 3 • (y1 : A))
    (h2 : (y1 : A) * y3 = (1 + q • (y2 : A)) * (1 + q ^ 3 • (y2 : A)) * (1 + q ^ 5 • (y2 : A)))
    (h3 : (y2 : A) * y4 = 1 + q ^ 3 • (y3 : A))
    (h4 : (y3 : A) * y5 = (1 + q • (y4 : A)) * (1 + q ^ 3 • (y4 : A)) * (1 + q ^ 5 • (y4 : A)))
    (h5 : (y4 : A) * y6 = 1 + q ^ 3 • (y5 : A))
    (h6 : (y5 : A) * y7 = (1 + q • (y6 : A)) * (1 + q ^ 3 • (y6 : A)) * (1 + q ^ 5 • (y6 : A))) :
    (y7 : A) * y1 = f ∧ (y6 : A) * y0 = g := by
  have hB : ((y6⁻¹ : Aˣ) : A) * g = y0 := window_three hqp L
    h1 h2 h3 h4 h5 h6 (by rw [Units.mul_inv_cancel_left, hg])
  have hB' : (y6 : A) * y0 = g := by rw [← hB, Units.mul_inv_cancel_left]
  refine ⟨?_, hB'⟩
  let e : Aˣ := f * y1⁻¹
  have he : (e : A) * y1 = f := by
    rw [← Units.val_mul]; exact congrArg _ (inv_mul_cancel_right _ _)
  have hw := window_three hqp (y₀ := (1 + q ^ 3 • (e : A)) * (y0⁻¹ : Aˣ)) L'
    (Units.inv_mul_cancel_right _ _) (he.trans hf) h1 h2 h3 h4 h5
  have h1 : (y6 : A) * y0 = 1 + q ^ 3 • (e : A) := by rw [hw, Units.inv_mul_cancel_right]
  rw [hB', hg] at h1
  rw [cancel hqp 3 h1, he]

end Window

end MathlibExt.Cluster.QuantumYSystem
