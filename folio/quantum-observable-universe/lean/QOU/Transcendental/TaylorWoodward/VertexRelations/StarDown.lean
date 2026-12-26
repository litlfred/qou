/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.VertexRelations.StarUp

set_option autoImplicit false

/-!
# Relations between `6j` symbols with neighbouring labels at one vertex: `star_down`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open MathlibExt.QuantumSixJ

noncomputable section

variable {h : ℝ}

/-- **One neighbouring label goes up and the other down.** -/
theorem star_down (hh : 0 < h) {f a b c d i₁ i₂ i₃ j₁ j₂ j₃ k₁ k₂ k₃ : ℕ} (e1 : i₁ + i₂ = j₁ + j₂) (e2 : b = i₁ + i₃)
    (e3 : a = i₂ + 1 + i₃) (e5 : d = j₁ + j₃ + 1) (e6 : c = j₂ + 1 + j₃) (e7 : b = k₁ + k₂) (e8 : f = k₂ + k₃ + 1) (e9 : d = k₁ + k₃) :
    let Q := qInt (Real.exp h + (Real.exp h)⁻¹)
    √(Q (k₃ + 1) * Q (k₂ + 1)) * Q (i₁ + i₂ + 2) * S6 h (i₁ + i₂ + 1) f a b c (d + 1) =
      √(Q (i₃ + 1) * Q (j₁ + j₂ + j₃ + 3) * Q (i₂ + 1) * Q (j₁ + 1)) * S6 h (i₁ + i₂) f a (b + 1) c d +
      √(Q (i₁ + 1) * Q (i₁ + i₂ + i₃ + 3) * Q (j₂ + 1) * Q (j₃ + 1)) * S6 h (i₁ + i₂ + 2) f a (b + 1) c d := by
  intro Q
  obtain ⟨α, hα⟩ : ∃ α, 2 * α = a + f + c := ⟨(a + f + c) / 2, by omega⟩
  obtain ⟨P, hP⟩ : ∃ P, 2 * P = i₁ + i₂ + 1 + f + b + c := ⟨(i₁ + i₂ + 1 + f + b + c) / 2, by omega⟩
  obtain ⟨Q', hQ⟩ : ∃ Q, 2 * Q = i₁ + i₂ + f + a + d := ⟨(i₁ + i₂ + f + a + d) / 2, by omega⟩
  obtain ⟨S, hS⟩ : ∃ S, 2 * S = b + c + a + (d + 1) := ⟨(b + c + a + (d + 1)) / 2, by omega⟩
  have s0 := S6_eq hh (x := i₁ + i₂ + 1) (f := f) (a := a) (b := b) (c := c) (d := d + 1) (p := i₂ + 1) (q := i₁) (r := i₃)
    (p' := j₂) (q' := j₁ + 1) (r' := j₃ + 1) (s := k₁) (t := k₂) (u := k₃ + 1) (α := α) (P := P) (Q := Q' + 1) (S := S)
    (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) hα hP (by omega) hS
  have s1 := S6_eq hh (x := i₁ + i₂) (f := f) (a := a) (b := b + 1) (c := c) (d := d) (p := i₂) (q := i₁) (r := i₃ + 1)
    (p' := j₂) (q' := j₁) (r' := j₃ + 1) (s := k₁) (t := k₂ + 1) (u := k₃) (α := α) (P := P) (Q := Q') (S := S)
    (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) hα (by omega) (by omega) (by omega)
  have s2 := S6_eq hh (x := i₁ + i₂ + 2) (f := f) (a := a) (b := b + 1) (c := c) (d := d) (p := i₂ + 1) (q := i₁ + 1) (r := i₃)
    (p' := j₂ + 1) (q' := j₁ + 1) (r' := j₃) (s := k₁) (t := k₂ + 1) (u := k₃) (α := α) (P := P + 1) (Q := Q' + 1) (S := S)
    (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) hα (by omega) (by omega) (by omega)
  have hu : ∀ n : ℕ, IsUnit (qInt (Real.exp h + (Real.exp h)⁻¹) (n + 1)) := fun n => (qInt_qFact_pos hh n).1.ne'.isUnit
  have rel := rSum_up_down hu (α := (α : ℤ)) (A := (i₂ + 1 + i₁ + i₃ : ℕ)) (B := (j₂ + 1 + j₁ + j₃ : ℕ) + 1) (C := (k₁ + k₂ + 1 + k₃ : ℕ))
    (P := (P : ℤ)) (Q := (Q' : ℤ) + 1) (S := (S : ℤ)) (by positivity) (by push_cast; omega)
  have I : ∀ n, 0 < Q (n + 1) := fun n => (qInt_qFact_pos hh n).1
  have I0 : ∀ n, 0 ≤ Q n := fun n => by
    cases n with
    | zero => simp [Q]
    | succ n => exact (I n).le
  have Z : ∀ (z : ℤ) (n : ℕ), z = n → zInt (Real.exp h + (Real.exp h)⁻¹) z = Q n := fun z n e => by rw [e, zInt_natCast]
  rw [Z _ (k₃ + 1) (by push_cast; omega), Z _ (i₁ + i₂ + 2) (by push_cast; omega), Z _ (i₁ + 1) (by push_cast; omega),
    Z _ (j₂ + 1) (by push_cast; omega), Z _ (i₃ + 1) (by push_cast; omega), Z _ (j₁ + j₂ + j₃ + 3) (by push_cast; omega)] at rel
  have c1 : ((i₂ + i₁ + (i₃ + 1) : ℕ) : ℤ) = (i₂ + 1 + i₁ + i₃ : ℕ) := by push_cast; ring
  have c2 : ((j₂ + (j₁ + 1) + (j₃ + 1) : ℕ) : ℤ) = (j₂ + 1 + j₁ + j₃ : ℕ) + 1 := by push_cast; ring
  have c3 : ((k₁ + k₂ + (k₃ + 1) : ℕ) : ℤ) = (k₁ + k₂ + 1 + k₃ : ℕ) := by push_cast; ring
  have c4 : ((k₁ + (k₂ + 1) + k₃ : ℕ) : ℤ) = (k₁ + k₂ + 1 + k₃ : ℕ) := by push_cast; ring
  have c5 : ((j₂ + j₁ + (j₃ + 1) : ℕ) : ℤ) = (j₂ + 1 + j₁ + j₃ : ℕ) := by push_cast; ring
  have c6 : ((i₂ + 1 + (i₁ + 1) + i₃ : ℕ) : ℤ) = (i₂ + 1 + i₁ + i₃ : ℕ) + 1 := by push_cast; ring
  have c7 : ((j₂ + 1 + (j₁ + 1) + j₃ : ℕ) : ℤ) = (j₂ + 1 + j₁ + j₃ : ℕ) + 1 := by push_cast; ring
  rw [c2, c3] at s0
  rw [c1, c4, c5] at s1
  rw [c4, c6, c7] at s2
  rw [add_sub_cancel_right, add_sub_cancel_right] at rel
  push_cast at s0 s1 s2 rel
  rw [s0, s1, s2]
  have tk : tri (Real.exp h + (Real.exp h)⁻¹) k₁ (k₂ + 1) k₃ * Q (k₃ + 1) =
      tri (Real.exp h + (Real.exp h)⁻¹) k₁ k₂ (k₃ + 1) * Q (k₂ + 1) := by
    have := tri_move h k₂ k₁ k₃
    unfold tri at this ⊢
    rw [show k₁ + (k₂ + 1) + k₃ + 1 = k₂ + 1 + k₁ + k₃ + 1 by ring, show k₁ + k₂ + (k₃ + 1) + 1 = k₂ + k₁ + (k₃ + 1) + 1 by ring]
    linear_combination -this
  have key := star_core (x := Q (i₁ + i₂ + 2))
    (R₀ := rSum (Real.exp h + (Real.exp h)⁻¹) α (i₂ + 1 + i₁ + i₃) (j₂ + 1 + j₁ + j₃ + 1) (k₁ + k₂ + 1 + k₃) P (Q' + 1) S)
    (R₁ := rSum (Real.exp h + (Real.exp h)⁻¹) α (i₂ + 1 + i₁ + i₃) (j₂ + 1 + j₁ + j₃) (k₁ + k₂ + 1 + k₃) P Q' S)
    (R₂ := -rSum (Real.exp h + (Real.exp h)⁻¹) α (i₂ + 1 + i₁ + i₃ + 1) (j₂ + 1 + j₁ + j₃ + 1) (k₁ + k₂ + 1 + k₃) (P + 1) (Q' + 1) S)
    (E := triNum (Real.exp h + (Real.exp h)⁻¹) a f c / triDen (Real.exp h + (Real.exp h)⁻¹) a f c)
    (I k₃) (I0 (k₂ + 1)) (I0 (i₃ + 1)) (I0 (j₁ + j₂ + j₃ + 3)) (I0 (i₂ + 1)) (I0 (j₁ + 1)) (I0 (i₁ + 1)) (I0 (j₂ + 1)) (I0 (i₁ + i₂ + i₃ + 3)) (I0 (j₃ + 1))
    (tri_move h i₂ i₁ i₃)
    (by have := tri_second hh j₂ j₁ (j₃ + 1); rw [show j₂ + j₁ + (j₃ + 1) + 2 = j₁ + j₂ + j₃ + 3 by ring] at this; exact this.symm)
    tk
    (by have := tri_second hh (i₂ + 1) i₁ i₃; rwa [show i₂ + 1 + i₁ + i₃ + 2 = i₁ + i₂ + i₃ + 3 by ring] at this)
    (tri_move h j₂ (j₁ + 1) j₃).symm
    (by linear_combination rel)
  rw [mul_neg, mul_neg, sub_neg_eq_add] at key
  exact key

end

end QOU.TaylorWoodward
