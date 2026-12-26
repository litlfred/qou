/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.EdgeSpace

set_option autoImplicit false

/-!
# The space of edge lengths of a tetrahedron and its symmetries

`y = (l₀₁; l₂₃, l₀₂, l₁₂, l₀₃, l₁₃)`. The Gram determinant and Jacobi's identity
`faceProd - angleTop 0 ^ 2 = sinh ^ 2 * gram`, and the action of the transpositions of the vertices.
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set

noncomputable section

namespace EdgeSpace

/-- minus the determinant of `(-cosh l_ab)` -/
def gram (y : EdgeSpace) : ℝ :=
  let x := Real.cosh y.1; let f := Real.cosh y.2.1; let a := Real.cosh y.2.2.1; let b := Real.cosh y.2.2.2.1
  let c := Real.cosh y.2.2.2.2.1; let d := Real.cosh y.2.2.2.2.2;
  -(1 - (x ^ 2 + a ^ 2 + c ^ 2 + b ^ 2 + d ^ 2 + f ^ 2) + 2 * (x * b * a + x * d * c + a * f * c + b * f * d) +
    ((x * f) ^ 2 + (a * d) ^ 2 + (c * b) ^ 2) - 2 * (x * f * (a * d) + x * f * (c * b) + a * d * (c * b)))

/-- **Jacobi's identity** at the edge `01`. -/
theorem jacobi (y : EdgeSpace) : faceProd y = angleTop 0 y ^ 2 + Real.sinh y.1 ^ 2 * gram y := by
  unfold faceProd angleTop angleNum triDet gram
  rw [Real.cosh_zero, Real.sinh_sq]
  ring

end EdgeSpace

end

end QOU.TaylorWoodward
