/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.VertexCoefficients.ValUp

set_option autoImplicit false

/-!
# The vertex relations in hyperbolic form, and the limits of their coefficients: `val_down`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter MathlibExt.QuantumSixJ EdgeSpace

noncomputable section

namespace Lab

open MathlibExt.Tetrahedron.Lab

variable {h : ℝ}

/-- `star_down` in hyperbolic form -/
theorem val_down (hh : 0 < h) {x f a b c d : ℕ} (A : Adm (x + 1, f, a, b, c, d + 1)) (h1 : b + 1 ≤ x + a) (h2 : a ≤ x + 1 + b)
    (h3 : x + 1 ≤ a + b) (h4 : d ≤ x + c) (h5 : c ≤ x + d) (h6 : x + 2 ≤ c + d) (h7 : f ≤ b + d + 1) (h8 : b + 1 ≤ f + d)
    (h9 : d + 1 ≤ b + f) :
    down₀ h (pos h (x + 1, f, a, b, c, d + 1)) * labValue h (x + 1, f, a, b, c, d + 1) =
      down₁ h (pos h (x + 1, f, a, b, c, d + 1)) * labValue h (x, f, a, b + 1, c, d) +
        down₂ h (pos h (x + 1, f, a, b, c, d + 1)) * labValue h (x + 2, f, a, b + 1, c, d) := by
  obtain ⟨⟨T, hT⟩, ⟨T', hT'⟩, -, ⟨T'', hT''⟩⟩ := A
  dsimp only at hT hT' hT''
  obtain ⟨i₁, hi₁⟩ := Nat.exists_eq_add_of_le (show a ≤ T by omega)
  obtain ⟨i₂, hi₂⟩ := Nat.exists_eq_add_of_le (show b + 1 ≤ T by omega)
  obtain ⟨i₃, hi₃⟩ := Nat.exists_eq_add_of_le (show x + 1 ≤ T by omega)
  obtain ⟨j₁, hj₁⟩ := Nat.exists_eq_add_of_le (show c + 1 ≤ T' by omega)
  obtain ⟨j₂, hj₂⟩ := Nat.exists_eq_add_of_le (show d + 1 ≤ T' by omega)
  obtain ⟨j₃, hj₃⟩ := Nat.exists_eq_add_of_le (show x + 2 ≤ T' by omega)
  obtain ⟨k₁, hk₁⟩ := Nat.exists_eq_add_of_le (show f ≤ T'' by omega)
  obtain ⟨k₂, hk₂⟩ := Nat.exists_eq_add_of_le (show d + 1 ≤ T'' by omega)
  obtain ⟨k₃, hk₃⟩ := Nat.exists_eq_add_of_le (show b + 1 ≤ T'' by omega)
  obtain rfl : x = i₁ + i₂ := by omega
  have k := star_down hh (f := f) (a := a) (b := b) (c := c) (d := d) (i₁ := i₁) (i₂ := i₂) (i₃ := i₃) (j₁ := j₁) (j₂ := j₂)
    (j₃ := j₃) (k₁ := k₁) (k₂ := k₂) (k₃ := k₃) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
  dsimp only at k
  have S := (Real.sinh_pos_iff.2 hh).le
  have z := qInt_mul_sinh h
  have R : ∀ {m n : ℕ}, m = n → (m : ℝ) = n := fun e => by exact_mod_cast e
  have ib := R (show b = i₁ + i₃ by omega); have ia := R (show a = i₂ + 1 + i₃ by omega)
  have jd := R (show d = j₁ + j₃ + 1 by omega); have jc := R (show c = j₂ + 1 + j₃ by omega)
  have ij := R (show i₁ + i₂ = j₁ + j₂ by omega)
  have kb := R (show b = k₁ + k₂ by omega); have kf := R (show f = k₂ + k₃ + 1 by omega); have kd := R (show d = k₁ + k₃ by omega)
  push_cast at ib ia jd jc ij kb kf kd
  have E : ∀ (m : ℕ) (t : ℝ), t = m * h → Real.sinh t = qInt (Real.exp h + (Real.exp h)⁻¹) m * Real.sinh h := fun m t e => by rw [e, z]
  have e0 : down₀ h (pos h (i₁ + i₂ + 1, f, a, b, c, d + 1)) = (√(qInt (Real.exp h + (Real.exp h)⁻¹) (k₃ + 1) *
      qInt (Real.exp h + (Real.exp h)⁻¹) (k₂ + 1)) * qInt (Real.exp h + (Real.exp h)⁻¹) (i₁ + i₂ + 2)) * Real.sinh h ^ 2 := by
    rw [show ∀ u v s : ℝ, u * v * s ^ 2 = (u * s) * (v * s) by intros; ring, sqrt_two S]
    unfold down₀ pos len
    dsimp only
    refine congrArg₂ (· * ·) (congrArg Real.sqrt (congrArg₂ (· * ·) (E (k₃ + 1) _ ?_) (E (k₂ + 1) _ ?_)))
      (E (i₁ + i₂ + 2) _ ?_) <;> push_cast
    · linear_combination (h / 2) * (kd + kf - kb)
    · linear_combination (h / 2) * (kb + kf - kd)
    · ring
  have e1 : down₁ h (pos h (i₁ + i₂ + 1, f, a, b, c, d + 1)) = √(qInt (Real.exp h + (Real.exp h)⁻¹) (i₃ + 1) *
      qInt (Real.exp h + (Real.exp h)⁻¹) (j₁ + j₂ + j₃ + 3) * qInt (Real.exp h + (Real.exp h)⁻¹) (i₂ + 1) *
      qInt (Real.exp h + (Real.exp h)⁻¹) (j₁ + 1)) * Real.sinh h ^ 2 := by
    rw [sqrt_four S]
    unfold down₁ pos len
    dsimp only
    refine congrArg Real.sqrt (congrArg₂ (· * ·) (congrArg₂ (· * ·) (congrArg₂ (· * ·) (E (i₃ + 1) _ ?_)
      (E (j₁ + j₂ + j₃ + 3) _ ?_)) (E (i₂ + 1) _ ?_)) (E (j₁ + 1) _ ?_)) <;> push_cast
    · linear_combination (h / 2) * (ia + ib)
    · linear_combination (h / 2) * (jc + jd + ij)
    · linear_combination (h / 2) * (ia - ib)
    · linear_combination (h / 2) * (jd - jc + ij)
  have e2 : down₂ h (pos h (i₁ + i₂ + 1, f, a, b, c, d + 1)) = √(qInt (Real.exp h + (Real.exp h)⁻¹) (i₁ + 1) *
      qInt (Real.exp h + (Real.exp h)⁻¹) (i₁ + i₂ + i₃ + 3) * qInt (Real.exp h + (Real.exp h)⁻¹) (j₂ + 1) *
      qInt (Real.exp h + (Real.exp h)⁻¹) (j₃ + 1)) * Real.sinh h ^ 2 := by
    rw [sqrt_four S]
    unfold down₂ pos len
    dsimp only
    refine congrArg Real.sqrt (congrArg₂ (· * ·) (congrArg₂ (· * ·) (congrArg₂ (· * ·) (E (i₁ + 1) _ ?_)
      (E (i₁ + i₂ + i₃ + 3) _ ?_)) (E (j₂ + 1) _ ?_)) (E (j₃ + 1) _ ?_)) <;> push_cast
    · linear_combination (h / 2) * (ib - ia)
    · linear_combination (h / 2) * (ib + ia)
    · linear_combination (h / 2) * (jc - jd + ij)
    · linear_combination (h / 2) * (jc + jd - ij)
  rw [e0, e1, e2]
  unfold labValue
  dsimp only
  linear_combination (scale h * Real.sinh h ^ 2) * k

end Lab

end

end QOU.TaylorWoodward
