/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Finset.Max
import Mathlib.Data.Fintype.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith

set_option autoImplicit false

/-!
# Minimising a reading does not fix the weights of a photon

A reading of the photon `γ = 1 + φ₀ σ₀ + φ₁ σ₁ + φ₀₁ σ₀ σ₁⁻¹` is affine in its three weights.

* `least_reading_iff`: with free weights it has no least value unless it ignores the photon.
* `least_on_simplex`: with weights in the simplex a least value sits at one of the four words.

So minimising a reading does not produce a photon with mixed weights.
-/

namespace QOU.PhotonReading

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Free weights have no least reading.** An affine reading `c + φ₀ x + φ₁ y + φ₀₁ z` has a least
value over all weights only when it does not depend on them. -/
theorem least_reading_iff (c x y z : K) :
    (∃ a b d : K, ∀ φ₀ φ₁ φ₀₁ : K,
      c + a * x + b * y + d * z ≤ c + φ₀ * x + φ₁ * y + φ₀₁ * z) ↔ x = 0 ∧ y = 0 ∧ z = 0 := by
  constructor
  · rintro ⟨a, b, d, H⟩
    have hx := H (a - x) b d
    have hy := H a (b - y) d
    have hz := H a b (d - z)
    refine ⟨?_, ?_, ?_⟩ <;> nlinarith [mul_self_nonneg x, mul_self_nonneg y, mul_self_nonneg z,
      mul_self_eq_zero (a := x), mul_self_eq_zero (a := y), mul_self_eq_zero (a := z)]
  · rintro ⟨rfl, rfl, rfl⟩; exact ⟨0, 0, 0, fun _ _ _ => by simp⟩

/-- **On a simplex of weights the least reading is at one word.** -/
theorem least_on_simplex (t w : Fin 4 → K) (hw : ∀ i, 0 ≤ w i) (h1 : ∑ i, w i = 1) :
    ∃ j, t j ≤ ∑ i, w i * t i := by
  obtain ⟨j, -, hj⟩ := Finset.exists_min_image Finset.univ t ⟨0, Finset.mem_univ 0⟩
  refine ⟨j, ?_⟩
  calc t j = ∑ i, w i * t j := by rw [← Finset.sum_mul, h1, one_mul]
    _ ≤ ∑ i, w i * t i :=
      Finset.sum_le_sum fun i _ => mul_le_mul_of_nonneg_left (hj i (Finset.mem_univ i)) (hw i)

end QOU.PhotonReading
