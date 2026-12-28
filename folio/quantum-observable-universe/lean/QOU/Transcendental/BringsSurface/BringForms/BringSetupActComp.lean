/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.BringSetupFormEqSum

/-!
# Composition of the actions of two permutations

Archimedean step: T2 `BringSetup.act_comp`
-/

set_option autoImplicit false

open Equiv

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open QOU.Brings.CurveChambers MathlibExt.FormPrimitive

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface} (B : BringSetup X) {Z : Type*}

theorem BringSetup.act_comp (g : Perm (Fin 5)) (f : Z → X.X) :
    B.S.act g⁻¹ ∘ (fun z => B.S.act g (f z)) = f :=
  funext fun z => (B.model.act_laws B.S).2.2.1 g (f z)

end RiemannSurfaceField
