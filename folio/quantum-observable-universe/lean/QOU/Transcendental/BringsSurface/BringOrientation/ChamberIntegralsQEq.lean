/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.ChamberValues
import QOU.Transcendental.BringsSurface.BringForms.ZeroSet
import QOU.Transcendental.BringsSurface.BringOrientation.GrowTogether
import QOU.Transcendental.BringsSurface.BringOrientation.PrimitiveConj
import QOU.Transcendental.BringsSurface.BringOrientation.SideCoordinates

/-!
# The two integrals on a triangle are complex conjugate

Archimedean step: T3 `ChamberIntegrals.Q_eq`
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

theorem ChamberIntegrals.Q_eq (j : Fin 5) (t : Tri) : I.Q j t = conj (I.P j t) := by
  haveI : PreconnectedSpace Tri :=
    isPreconnected_iff_preconnectedSpace.1 (convex_stdSimplex ℝ (Fin 3)).isPreconnected
  have hk : Continuous fun t : Tri => B.S.kappa (B.s t) :=
    (B.model.continuous_symmetries B.S).2.comp B.cont
  have h := (I.hQ j).sub_eq hk (B.isPrimAlong_conj (I.hP j)) t (cor 0)
  rw [(I.zero j).1, (I.zero j).2, map_zero, sub_zero] at h
  exact sub_eq_zero.1 h

end RiemannSurfaceField
