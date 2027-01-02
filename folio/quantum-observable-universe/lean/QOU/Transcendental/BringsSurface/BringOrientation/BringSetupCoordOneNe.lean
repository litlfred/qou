/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringOrientation.BringSetupExistsConj

/-!
# The coordinate `x₁` is not zero on the side

Archimedean step: T3 `BringSetup.coord_one_ne`
-/

set_option autoImplicit false

open Equiv ComplexConjugate

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open QOU.Brings.CurveChambers QOU.Brings.ChamberTable QOU.Brings.QuinticRoots
    QOU.Brings.TriangleSides

open BringRealSide

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface} (B : BringSetup X)

theorem BringSetup.coord_one_ne {t : Fin 3 → ℝ} (ht : t ∈ Tri) (h2 : t 2 = 0) (h0 : t 0 ≠ 0) :
    B.F (B.s t) (B.s t) 1 ≠ 0 := fun h => h0 (by
  have h1 := (forms_zero (B.model.isB (B.s t)) (B.model.ne (B.s t))).2.1.1 (by
    simp [formQ, e5, h])
  rw [(B.tri t ht).1, h2, add_zero] at h1
  exact h1)

end RiemannSurfaceField
