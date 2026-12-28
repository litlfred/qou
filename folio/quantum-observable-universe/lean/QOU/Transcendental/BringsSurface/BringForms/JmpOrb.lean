/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.JmpNb

/-!
# The sum of the changes around a corner is zero

Archimedean step: T2 `jmp_orb`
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

theorem jmp_orb (a : Fin 5 → ℂ) (i : Fin 240) (f e : Fin 3) (he : e ≠ f) :
    ∑ n ∈ Finset.range (nc e), I.jmp a (orb e i f n).1 (orb e i f n).2 = 0 :=
  orb_sum (T := fun i e => I.val a i (cor e))
    (fun i _ _ hf => I.val_nb a i (corner_ne hf)) i f e he

end ChamberIntegrals

end RiemannSurfaceField
