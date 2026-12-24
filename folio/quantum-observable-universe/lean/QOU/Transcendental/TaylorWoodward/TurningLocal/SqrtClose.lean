/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningLocal.LocalGapClose

set_option autoImplicit false

/-!
# The Airy scale: `sqrt_close`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {C c ρ T e t : ℝ} {a a₁ a₂ a₃ Ψ : ℝ → ℝ}

theorem sqrt_close {q δ y B : ℝ} (hq : 0 ≤ q) (hδ : 0 < δ) (hy : 0 < y) (h : |q ^ 2 - y| ≤ B * δ ^ 2) : |q - √y| ≤ √B * δ := by
  have c5 : (q - √y) ^ 2 ≤ |q ^ 2 - y| := by
    have n2 := Real.sqrt_nonneg y
    have e3 : q ^ 2 - y = (q - √y) * (q + √y) := by nlinarith [Real.sq_sqrt hy.le]
    rw [e3, abs_mul, ← sq_abs, sq]
    refine mul_le_mul_of_nonneg_left ?_ (abs_nonneg _)
    rw [abs_of_nonneg (by positivity : 0 ≤ q + √y), abs_le]
    constructor <;> linarith
  refine (Real.abs_le_sqrt (c5.trans h)).trans (le_of_eq ?_)
  rw [Real.sqrt_mul' _ (sq_nonneg δ), Real.sqrt_sq hδ.le]

end

end QOU.TaylorWoodward.TurningPoint
