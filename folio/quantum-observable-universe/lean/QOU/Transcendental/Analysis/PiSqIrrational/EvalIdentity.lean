/-
Adapted from Mathlib `Mathlib/Analysis/Real/Pi/Irrational.lean`
(Copyright (c) 2022 Bhavik Mehta, Apache 2.0); the proofs there are private.
-/
import QOU.Transcendental.Analysis.PiSqIrrational.IOne
import QOU.Arithmetic.CartwrightPolynomials

/-!
# Cartwright's identity in `θ²` (`π²` irrational, step 4)

Archimedean step: T3 sinPolySq_add_cosPolySq_eval
-/

noncomputable section

open intervalIntegral MeasureTheory.MeasureSpace Set Polynomial Real
open scoped Nat

namespace QOU.Transcendental.PiSqIrrational

variable {n : ℕ} {θ : ℝ}

open QOU.Arithmetic.CartwrightPolynomials in
/-- Cartwright's identity, with the polynomials in `θ²`. -/
lemma sinPolySq_add_cosPolySq_eval (θ : ℝ) :
    ∀ n : ℕ,
      I n θ * θ ^ (2 * n + 1) = n ! * ((sinPolySq n).eval₂ (Int.castRingHom _) (θ ^ 2) * sin θ +
        θ * (cosPolySq n).eval₂ (Int.castRingHom _) (θ ^ 2) * cos θ)
  | 0 => by simp [sinPolySq, cosPolySq, I_zero]
  | 1 => by rw [I_one]; simp [sinPolySq, cosPolySq]; ring
  | n + 2 => by
      calc I (n + 2) θ * θ ^ (2 * (n + 2) + 1) = I (n + 2) θ * θ ^ 2 * θ ^ (2 * n + 3) := by ring
        _ = 2 * (n + 2) * (2 * n + 3) * (I (n + 1) θ * θ ^ (2 * (n + 1) + 1)) -
            4 * (n + 2) * (n + 1) * θ ^ 2 * (I n θ * θ ^ (2 * n + 1)) := by rw [show I (n + 2) θ * θ ^ 2 = 2 * (n + 2) * (2 * n + 3) * I (n + 1) θ -
              4 * (n + 2) * (n + 1) * I n θ by rw [recursion' (n + 1)]; push_cast; ring]; ring
        _ = _ := by
          simp [sinPolySq_add_cosPolySq_eval, sinPolySq, cosPolySq, Nat.factorial_succ]; ring

end QOU.Transcendental.PiSqIrrational
