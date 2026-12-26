/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.TetrahedronLengths
import QOU.Transcendental.TaylorWoodward.NormStep

set_option autoImplicit false

/-!
# HyperbolicRecurrence: `triDet_eq`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open MathlibExt.QuantumSixJ

/-- `det (cosh)` of a triangle with sides `x, y, z` -/
noncomputable def triDet (x y z : ℝ) : ℝ :=
  1 + 2 * Real.cosh x * Real.cosh y * Real.cosh z - Real.cosh x ^ 2 - Real.cosh y ^ 2 - Real.cosh z ^ 2

theorem triDet_eq (x y z : ℝ) : triDet x y z =
    4 * ((Real.sinh ((x + y - z) / 2) * Real.sinh ((x + z - y) / 2)) *
      (Real.sinh ((y + z - x) / 2) * Real.sinh ((x + y + z) / 2))) := by
  rw [sinh_mul_sinh, sinh_mul_sinh, show (x + y - z) / 2 + (x + z - y) / 2 = x by ring,
    show (x + y - z) / 2 - (x + z - y) / 2 = y - z by ring,
    show (y + z - x) / 2 + (x + y + z) / 2 = y + z by ring,
    show (y + z - x) / 2 - (x + y + z) / 2 = -x by ring, Real.cosh_neg, Real.cosh_add, Real.cosh_sub]
  have h1 := Real.cosh_sq y
  have h2 := Real.cosh_sq z
  unfold triDet
  linear_combination (Real.cosh z ^ 2 - 1) * h1 + Real.sinh y ^ 2 * h2

end QOU.TaylorWoodward
