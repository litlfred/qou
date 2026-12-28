/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.IsPrimAlongVal

/-!
# The change of the primitive across a side is constant

Archimedean step: T2 `val_nb`
-/

set_option autoImplicit false

open Equiv

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open QOU.Brings.CurveChambers QOU.Brings.ChamberTable MathlibExt.FormPrimitive
    QOU.Brings.TriangleSides

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface}

namespace ChamberIntegrals

variable {B : BringSetup X} (I : ChamberIntegrals B)

theorem val_nb (a : Fin 5 → ℂ) (i : Fin 240) {e : Fin 3} {t : Tri} (ht : t.1 e = 0) :
    I.val a (nb e i) t = I.val a i t + I.jmp a i e := by
  fin_cases e
  · exact value_nb_zero (fun j => (I.side0 t ht j).trans (by ring)) a i
  · refine (value_nb (e := 1) (by decide) (I.side1 t ht) a i).trans ?_
    exact (add_zero _).symm
  · refine (value_nb (e := 2) (by decide) (I.side2 t ht) a i).trans ?_
    exact (add_zero _).symm

end ChamberIntegrals

end RiemannSurfaceField
