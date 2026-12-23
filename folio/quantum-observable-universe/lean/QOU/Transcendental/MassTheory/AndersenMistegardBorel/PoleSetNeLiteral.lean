/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MassTheory.AndersenMistegardBorel
import QOU.Transcendental.MathlibExt.LineResidue.Defs

/-!
# Seifert homology spheres: the surgery sum and its expansion

Archimedean step: T3 `pole_set_ne_literal`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace QOU.Mass.AndersenMistegard
open Complex Complex.LineResidue

/-- **Equation (5) read as an equality of subsets of `ℂ` fails for every data `X`**: the poles are `iπm²/(2P)`, on the
positive imaginary axis, while `−2πi CS* + 2πiℤ` is invariant under `ζ ↦ ζ − 2πi`. -/
theorem pole_set_ne_literal (X : SeifertWRTData) :
    {ζ : ℂ | ∃ w ≠ 0, ζ = (w / X.κ) ^ 2 ∧ meromorphicOrderAt (borelCore X.p) w < 0} ≠
      {ζ : ℂ | ∃ θ ∈ X.csStar, ∃ k : ℤ, ζ = -2 * π * I * θ + 2 * π * I * k} := by
  have hp2 : ∀ j, 2 ≤ X.p j := X.two_le
  have hP : X.P ≠ 0 := Finset.prod_ne_zero_iff.mpr fun j _ => by have := hp2 j; omega
  rw [pole_set_eq X.p (fun j => by have := hp2 j; omega) X.κ_sq hP]
  intro h
  have h1 : ((1 : ℤ) : ℂ) ^ 2 * π * I / (2 * X.P) ∈ {ζ : ℂ | ∃ m : ℤ, m ≠ 0 ∧ divCount X.p m + 3 ≤ X.n ∧ ζ = (m : ℂ) ^ 2 * π * I / (2 * X.P)} := by
    refine ⟨1, one_ne_zero, ?_, rfl⟩
    have : divCount X.p 1 = 0 := by
      rw [divCount, Finset.card_eq_zero, Finset.filter_eq_empty_iff]
      intro j _ hj
      have := hp2 j
      have h3 := Int.le_of_dvd one_pos hj
      omega
    rw [this]; exact X.three_le
  rw [h] at h1
  obtain ⟨θ, hθ, k, e⟩ := h1
  have h2 : ((1 : ℤ) : ℂ) ^ 2 * π * I / (2 * X.P) - 2 * π * I ∈ {ζ : ℂ | ∃ θ ∈ X.csStar, ∃ k : ℤ, ζ = -2 * π * I * θ + 2 * π * I * k} :=
    ⟨θ, hθ, k - 1, by rw [e]; push_cast; ring⟩
  rw [← h] at h2
  obtain ⟨m, -, -, e2⟩ := h2
  have hP0 : (1 : ℝ) ≤ X.P := by exact_mod_cast Nat.pos_of_ne_zero hP
  have e3 : ∀ m : ℤ, (m : ℂ) ^ 2 * π * I / (2 * X.P) = ((m ^ 2 * π / (2 * X.P) : ℝ) : ℂ) * I := fun m => by push_cast; ring
  rw [e3, e3, show (2 * π * I : ℂ) = ((2 * π : ℝ) : ℂ) * I by push_cast; rfl, ← sub_mul, ← ofReal_sub] at e2
  have e4 := ofReal_injective (mul_right_cancel₀ I_ne_zero e2)
  have h5 : (0 : ℝ) ≤ m ^ 2 * π / (2 * X.P) := by have := Real.pi_pos; positivity
  have h6 : ((1 : ℤ) : ℝ) ^ 2 * π / (2 * X.P) ≤ π := by
    rw [div_le_iff₀ (by positivity)]; push_cast; nlinarith [Real.pi_pos]
  linarith [Real.pi_pos]

end QOU.Mass.AndersenMistegard
