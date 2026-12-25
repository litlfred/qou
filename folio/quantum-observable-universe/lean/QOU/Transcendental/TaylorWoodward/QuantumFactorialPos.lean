/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.QuantumIntegerSinh
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

set_option autoImplicit false

/-!
# Quantum integers and factorials are positive at `q = exp t`, `t > 0`
-/

namespace QOU.TaylorWoodward

open MathlibExt.QuantumSixJ

theorem qInt_qFact_pos {t : ℝ} (ht : 0 < t) (n : ℕ) :
    0 < qInt (Real.exp t + (Real.exp t)⁻¹) (n + 1) ∧ 0 < qFact (Real.exp t + (Real.exp t)⁻¹) n := by
  have p : ∀ n, 0 < qInt (Real.exp t + (Real.exp t)⁻¹) (n + 1) := fun n => by
    have h1 := qInt_mul_sinh t (n + 1)
    have h2 : 0 < Real.sinh ((n + 1 : ℕ) * t) := Real.sinh_pos_iff.2 (by positivity)
    exact pos_of_mul_pos_left (h1 ▸ h2) (Real.sinh_pos_iff.2 ht).le
  exact ⟨p n, Finset.prod_pos fun i _ => p i⟩

end QOU.TaylorWoodward
