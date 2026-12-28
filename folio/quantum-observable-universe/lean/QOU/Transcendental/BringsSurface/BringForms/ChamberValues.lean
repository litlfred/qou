/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.SumJmp
import QOU.Transcendental.BringsSurface.BringForms.SideIntegrals

/-!
# Primitives of the holomorphic forms on the chambers of Bring's curve

`ChamberIntegrals B` has the primitives of the five coordinate forms along the fundamental triangle
and its mirror image, with the two numbers `α` and `β`. From these, `val a i` is a primitive of the
form with the coefficients `a` along the chamber `i`, and it changes across a side of the kind `e`
by the constant `jmp a i e`, a combination of `α` and `β`.

Archimedean step: T2 `BringSetup.nonempty_chamberIntegrals`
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

end ChamberIntegrals

theorem BringSetup.nonempty_chamberIntegrals (B : BringSetup X) {Λ : AddSubgroup ℂ}
    (hΛ : IsDiscreteGroup Λ) {u : X.X → ℂ} (hu : IsTorusMap Λ (form B.F B.r coeffB) u) :
    Nonempty (ChamberIntegrals B) := by
  obtain ⟨P, Q, α, β, h1, h2, h0, h3, h4, h5⟩ := B.exists_side_integrals hΛ hu
  exact ⟨⟨P, Q, α, β, h1, h2, h0, h3, h4, h5⟩⟩

end RiemannSurfaceField
