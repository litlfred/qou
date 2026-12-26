/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatCase.PosOfTriDet

set_option autoImplicit false

/-!
# Taylor and Woodward, Theorem 9.0.6 (b): `angleSum_apply`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron MathlibExt.QuantumSixJ

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

variable {p q r : ℝ} {y : EdgeSpace}

theorem angleSum_apply {l : Fin 4 → Fin 4 → ℝ} (s : ∀ a b, l a b = l b a) (x : Fin 4 → Fin 4 → ℝ) : angleSum l x =
    edgeAngle (toSpace l) * x 0 1 + edgeAngle (toSpace l).swap12 * x 0 2 + edgeAngle (toSpace l).first03 * x 0 3 +
      edgeAngle (toSpace l).swap02 * x 1 2 + edgeAngle (toSpace l).first13 * x 1 3 + edgeAngle (toSpace l).first23 * x 2 3 := by
  have e1 : extAngle l 0 1 2 3 = EdgeSpace.edgeAngle (toSpace l) := by
    simp only [extAngle, faceDet, EdgeSpace.edgeAngle, EdgeSpace.edgeCos, EdgeSpace.angleTop, EdgeSpace.faceProd, angleNum, triDet, toSpace, Real.cosh_zero]
    congr 2 <;> first | ring1 | (congr 1; ring1)
  have e2 : extAngle l 0 2 1 3 = EdgeSpace.edgeAngle (toSpace l).swap12 := by
    simp only [extAngle, faceDet, EdgeSpace.edgeAngle, EdgeSpace.edgeCos, EdgeSpace.angleTop, EdgeSpace.faceProd, angleNum, triDet, toSpace, EdgeSpace.swap12, Real.cosh_zero, s 2 1]
    congr 2 <;> first | ring1 | (congr 1; ring1)
  have e3 : extAngle l 0 3 1 2 = EdgeSpace.edgeAngle (toSpace l).first03 := by
    simp only [extAngle, faceDet, EdgeSpace.edgeAngle, EdgeSpace.edgeCos, EdgeSpace.angleTop, EdgeSpace.faceProd, angleNum, triDet, toSpace, EdgeSpace.first03, EdgeSpace.swap12,
      EdgeSpace.swap23, Real.cosh_zero, s 3 1, s 3 2]
    congr 2 <;> first | ring1 | (congr 1; ring1)
  have e4 : extAngle l 1 2 0 3 = EdgeSpace.edgeAngle (toSpace l).swap02 := by
    simp only [extAngle, faceDet, EdgeSpace.edgeAngle, EdgeSpace.edgeCos, EdgeSpace.angleTop, EdgeSpace.faceProd, angleNum, triDet, toSpace, EdgeSpace.swap02, Real.cosh_zero, s 1 0,
      s 2 0]
    congr 2 <;> first | ring1 | (congr 1; ring1)
  have e5 : extAngle l 1 3 0 2 = EdgeSpace.edgeAngle (toSpace l).first13 := by
    simp only [extAngle, faceDet, EdgeSpace.edgeAngle, EdgeSpace.edgeCos, EdgeSpace.angleTop, EdgeSpace.faceProd, angleNum, triDet, toSpace, EdgeSpace.first13, EdgeSpace.swap02,
      EdgeSpace.swap23, Real.cosh_zero, s 1 0, s 3 0, s 3 2]
    congr 2 <;> first | ring1 | (congr 1; ring1)
  have e6 : extAngle l 2 3 0 1 = EdgeSpace.edgeAngle (toSpace l).first23 := by
    simp only [extAngle, faceDet, EdgeSpace.edgeAngle, EdgeSpace.edgeCos, EdgeSpace.angleTop, EdgeSpace.faceProd, angleNum, triDet, toSpace, EdgeSpace.first23, EdgeSpace.swap12,
      EdgeSpace.swap02, EdgeSpace.swap23, Real.cosh_zero, s 2 0, s 2 1, s 3 0, s 3 1]
    congr 2 <;> first | ring1 | (congr 1; ring1)
  unfold angleSum
  rw [e1, e2, e3, e4, e5, e6]

end

end QOU.TaylorWoodward
