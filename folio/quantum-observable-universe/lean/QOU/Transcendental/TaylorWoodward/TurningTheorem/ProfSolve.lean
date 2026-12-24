/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningTheorem.ExpMulConj

set_option autoImplicit false

/-!
# The value at a turning point: `prof_solve`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology AiryIntegral

noncomputable section

theorem prof_solve (S S' : ℝ → ℂ) {Z : ℝ} (hZ : 0 < Z) : S Z = prof Z * con₁ S S' Z - conj (prof Z) * con₂ S S' Z ∧
    S' Z = prof' Z * con₁ S S' Z - conj (prof' Z) * con₂ S S' Z := by
  have h := prof_wr hZ
  have I0 : (2 * I : ℂ) ≠ 0 := by simp
  constructor
  · rw [con₁, con₂, ← mul_div_assoc, ← mul_div_assoc, ← sub_div, eq_div_iff I0]; linear_combination -S Z * h
  · rw [con₁, con₂, ← mul_div_assoc, ← mul_div_assoc, ← sub_div, eq_div_iff I0]; linear_combination -S' Z * h

end

end QOU.TaylorWoodward.TurningPoint
