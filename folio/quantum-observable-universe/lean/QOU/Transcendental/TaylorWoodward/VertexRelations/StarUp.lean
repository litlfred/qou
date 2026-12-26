/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.VertexRelations.TriFirst

set_option autoImplicit false

/-!
# Relations between `6j` symbols with neighbouring labels at one vertex: `star_up`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open MathlibExt.QuantumSixJ

noncomputable section

variable {h : ℝ}

/-- **Both neighbouring labels go up.** -/
theorem star_up (hh : 0 < h) {f a b c d i₁ i₂ i₃ j₁ j₂ j₃ k₁ k₂ k₃ : ℕ} (e1 : i₁ + i₂ = j₁ + j₂) (e2 : b = i₁ + i₃)
    (e3 : a = i₂ + 1 + i₃) (e5 : d = j₁ + j₃) (e6 : c = j₂ + 1 + j₃) (e7 : b = k₁ + k₂) (e8 : f = k₂ + k₃) (e9 : d = k₁ + k₃) :
    let Q := qInt (Real.exp h + (Real.exp h)⁻¹)
    √(Q (k₁ + k₂ + k₃ + 2) * Q (k₁ + 1)) * Q (i₁ + i₂ + 2) * S6 h (i₁ + i₂ + 1) f a b c d =
      √(Q (i₃ + 1) * Q (j₃ + 1) * Q (i₂ + 1) * Q (j₂ + 1)) * S6 h (i₁ + i₂) f a (b + 1) c (d + 1) -
      √(Q (i₁ + 1) * Q (i₁ + i₂ + i₃ + 3) * Q (j₁ + 1) * Q (j₁ + j₂ + j₃ + 3)) * S6 h (i₁ + i₂ + 2) f a (b + 1) c (d + 1) := by
  intro Q
  obtain ⟨α, hα⟩ : ∃ α, 2 * α = a + f + c := ⟨(a + f + c) / 2, by omega⟩
  obtain ⟨P, hP⟩ : ∃ P, 2 * P = i₁ + i₂ + 1 + f + b + c := ⟨(i₁ + i₂ + 1 + f + b + c) / 2, by omega⟩
  obtain ⟨Q', hQ⟩ : ∃ Q, 2 * Q = i₁ + i₂ + 1 + f + a + d := ⟨(i₁ + i₂ + 1 + f + a + d) / 2, by omega⟩
  obtain ⟨S, hS⟩ : ∃ S, 2 * S = b + c + a + d := ⟨(b + c + a + d) / 2, by omega⟩
  have s0 := S6_eq hh (x := i₁ + i₂ + 1) (f := f) (a := a) (b := b) (c := c) (d := d) (p := i₂ + 1) (q := i₁) (r := i₃)
    (p' := j₂ + 1) (q' := j₁) (r' := j₃) (s := k₁) (t := k₂) (u := k₃) (α := α) (P := P) (Q := Q') (S := S)
    (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) hα hP hQ hS
  have s1 := S6_eq hh (x := i₁ + i₂) (f := f) (a := a) (b := b + 1) (c := c) (d := d + 1) (p := i₂) (q := i₁) (r := i₃ + 1)
    (p' := j₂) (q' := j₁) (r' := j₃ + 1) (s := k₁ + 1) (t := k₂) (u := k₃) (α := α) (P := P) (Q := Q') (S := S + 1)
    (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) hα (by omega) (by omega) (by omega)
  have s2 := S6_eq hh (x := i₁ + i₂ + 2) (f := f) (a := a) (b := b + 1) (c := c) (d := d + 1) (p := i₂ + 1) (q := i₁ + 1) (r := i₃)
    (p' := j₂ + 1) (q' := j₁ + 1) (r' := j₃) (s := k₁ + 1) (t := k₂) (u := k₃) (α := α) (P := P + 1) (Q := Q' + 1) (S := S + 1)
    (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) hα (by omega) (by omega) (by omega)
  have hu : ∀ n : ℕ, IsUnit (qInt (Real.exp h + (Real.exp h)⁻¹) (n + 1)) := fun n => (qInt_qFact_pos hh n).1.ne'.isUnit
  have rel := rSum_up_up hu (α := (α : ℤ)) (A := (i₂ + 1 + i₁ + i₃ : ℕ)) (B := (j₂ + 1 + j₁ + j₃ : ℕ)) (C := (k₁ + k₂ + k₃ : ℕ))
    (P := (P : ℤ)) (Q := (Q' : ℤ)) (S := (S : ℤ)) (by positivity) (by push_cast; omega)
  have I : ∀ n, 0 < Q (n + 1) := fun n => (qInt_qFact_pos hh n).1
  have I0 : ∀ n, 0 ≤ Q n := fun n => by
    cases n with
    | zero => simp [Q]
    | succ n => exact (I n).le
  have Z : ∀ (z : ℤ) (n : ℕ), z = n → zInt (Real.exp h + (Real.exp h)⁻¹) z = Q n := fun z n e => by rw [e, zInt_natCast]
  rw [Z _ (k₁ + k₂ + k₃ + 2) (by push_cast; omega), Z _ (i₁ + i₂ + 2) (by push_cast; omega), Z _ (j₃ + 1) (by push_cast; omega),
    Z _ (i₃ + 1) (by push_cast; omega), Z _ (i₁ + 1) (by push_cast; omega), Z _ (j₁ + 1) (by push_cast; omega)] at rel
  have c1 : ((i₂ + i₁ + (i₃ + 1) : ℕ) : ℤ) = (i₂ + 1 + i₁ + i₃ : ℕ) := by push_cast; ring
  have c2 : ((j₂ + j₁ + (j₃ + 1) : ℕ) : ℤ) = (j₂ + 1 + j₁ + j₃ : ℕ) := by push_cast; ring
  have c3 : ((k₁ + 1 + k₂ + k₃ : ℕ) : ℤ) = (k₁ + k₂ + k₃ : ℕ) + 1 := by push_cast; ring
  have c4 : ((i₂ + 1 + (i₁ + 1) + i₃ : ℕ) : ℤ) = (i₂ + 1 + i₁ + i₃ : ℕ) + 1 := by push_cast; ring
  have c5 : ((j₂ + 1 + (j₁ + 1) + j₃ : ℕ) : ℤ) = (j₂ + 1 + j₁ + j₃ : ℕ) + 1 := by push_cast; ring
  rw [c1, c2, c3] at s1
  rw [c3, c4, c5] at s2
  push_cast at s0 s1 s2 rel
  rw [s0, s1, s2]
  exact star_core (I _) (I0 _) (I0 _) (I0 _) (I0 _) (I0 _) (I0 _) (I0 _) (I0 _) (I0 _) (tri_move h i₂ i₁ i₃)
    (tri_move h j₂ j₁ j₃) (tri_first hh k₁ k₂ k₃)
    (by have := tri_second hh (i₂ + 1) i₁ i₃; rwa [show i₂ + 1 + i₁ + i₃ + 2 = i₁ + i₂ + i₃ + 3 by ring] at this)
    (by have := tri_second hh (j₂ + 1) j₁ j₃; rwa [show j₂ + 1 + j₁ + j₃ + 2 = j₁ + j₂ + j₃ + 3 by ring] at this)
    (by linear_combination rel)

end

end QOU.TaylorWoodward
