/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.MiddleCoefficient.ZIntMulSinh

set_option autoImplicit false

/-!
# MiddleCoefficient: `sinh_mul_sinh`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open MathlibExt.QuantumSixJ

theorem sinh_mul_sinh (u v : ℝ) : Real.sinh u * Real.sinh v = (Real.cosh (u + v) - Real.cosh (u - v)) / 2 := by
  rw [Real.cosh_add, Real.cosh_sub]; ring

end QOU.TaylorWoodward
