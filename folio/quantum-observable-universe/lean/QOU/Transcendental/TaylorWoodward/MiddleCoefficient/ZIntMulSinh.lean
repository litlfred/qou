/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.TetrahedronLengths
import QOU.Transcendental.TaylorWoodward.QuantumIntegerSinh
import MathlibExt.QuantumSixJ.RacahRecurrence

set_option autoImplicit false

/-!
# MiddleCoefficient: `zInt_mul_sinh`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open MathlibExt.QuantumSixJ

theorem zInt_mul_sinh (t : ℝ) (n : ℤ) :
    zInt (Real.exp t + (Real.exp t)⁻¹) n * Real.sinh t = Real.sinh (n * t) := by
  obtain ⟨m, rfl | rfl⟩ := n.eq_nat_or_neg
  · simpa using qInt_mul_sinh t m
  · rw [zInt_neg, zInt_natCast, neg_mul, qInt_mul_sinh]; push_cast; rw [neg_mul, Real.sinh_neg]

end QOU.TaylorWoodward
