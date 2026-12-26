/-
Adapted from Mathlib `Mathlib/Analysis/Real/Pi/Irrational.lean`
(Copyright (c) 2022 Bhavik Mehta, Apache 2.0); the proofs there are private.
-/
import QOU.Transcendental.Analysis.PiSqIrrational.IZero

/-!
# `I 1` (`π²` irrational, step 3)

Archimedean step: T3 I_one
-/

noncomputable section

open intervalIntegral MeasureTheory.MeasureSpace Set Polynomial Real
open scoped Nat

namespace QOU.Transcendental.PiSqIrrational

variable {n : ℕ} {θ : ℝ}

/-- `I 1 θ · θ³ = 4 sin θ − 4θ cos θ`. -/
lemma I_one : I 1 θ * θ ^ 3 = 4 * sin θ - 4 * θ * cos θ := by
  rw [_root_.pow_succ, ← mul_assoc, recursion' 0, sub_mul, add_mul, mul_assoc _ (I 0 θ), I_zero]
  ring

end QOU.Transcendental.PiSqIrrational
