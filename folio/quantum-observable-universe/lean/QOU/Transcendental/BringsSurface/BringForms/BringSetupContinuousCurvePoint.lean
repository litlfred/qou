/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.ChamberValues
import QOU.Transcendental.BringsSurface.CurveTriangulation.ExistsCurvePoint
import QOU.Transcendental.MathlibExt.FormPrimitive.Glue

/-!
# The chambers are continuous

Archimedean step: T2 `BringSetup.continuous_curvePoint`
-/

set_option autoImplicit false

open Equiv Finset

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open QOU.Brings.CurveChambers QOU.Brings.ChamberTable MathlibExt.FormPrimitive
    QOU.Brings.TriangleSides

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface} {B : BringSetup X}

/-- The chambers are continuous. -/
theorem BringSetup.continuous_curvePoint (B : BringSetup X) (i : Fin 240) :
    Continuous fun t : Tri => B.S.curvePoint B.s i t := by
  refine ((B.model.continuous_symmetries B.S).1 (pm i)).comp ?_
  cases hi : sg i
  · simpa [hi] using B.cont
  · simpa [hi, Function.comp_def] using (B.model.continuous_symmetries B.S).2.comp B.cont

end RiemannSurfaceField
