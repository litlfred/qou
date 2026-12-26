/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AllTetrahedra.GoodOfPreconnected

set_option autoImplicit false

/-!
# The asymptotics at every nondegenerate tetrahedron: `jacobi_opposite`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set EdgeSpace

noncomputable section

/-! ### The right-angled tetrahedra -/

namespace EdgeSpace

/-- `sinh² f · cosh x` for the right-angled tetrahedron -/
def kk (q : ℝ × ℝ × ℝ × ℝ × ℝ) : ℝ :=
  Real.cosh q.1 * (Real.cosh q.2.1 * Real.cosh q.2.2.2.2 + Real.cosh q.2.2.2.1 * Real.cosh q.2.2.1) -
    Real.cosh q.2.1 * Real.cosh q.2.2.1 - Real.cosh q.2.2.2.1 * Real.cosh q.2.2.2.2

/-- Jacobi's identity at the edge `23` -/
theorem jacobi_opposite (x : ℝ) (q : ℝ × ℝ × ℝ × ℝ × ℝ) : Real.sinh q.1 ^ 2 * gram (x, q) =
    triDet q.1 q.2.1 q.2.2.2.1 * triDet q.1 q.2.2.1 q.2.2.2.2 - (Real.sinh q.1 ^ 2 * Real.cosh x - kk q) ^ 2 := by
  unfold gram triDet kk
  rw [Real.sinh_sq]; ring

end EdgeSpace

end

end QOU.TaylorWoodward
