/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringOrientation.SideTApply

/-!
# The third side is a continuous path

Archimedean step: T3 `continuous_sideT`
-/

set_option autoImplicit false

open Filter Topology Set ComplexConjugate MathlibExt.BringResidueForm

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open QOU.Brings.CurveChambers QOU.Brings.ChamberTable MathlibExt.FormPrimitive
    QOU.Brings.TriangleSides

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface} {B : BringSetup X} (I : ChamberIntegrals B)

theorem continuous_sideT : Continuous sideT :=
  Continuous.subtype_mk (AffineMap.lineMap_continuous.comp
    (continuous_subtype_val.comp continuous_projIcc)) _

end RiemannSurfaceField
