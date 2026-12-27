/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.BringsSurface.SurfaceFunctionField.AevalEqZero

set_option autoImplicit false

/-!
# The meromorphic functions on a projective curve: `transcendental_quot`

Archimedean step: T3 `transcendental_quot`
-/

open Filter Topology RiemannRoch MvPolynomial

open scoped Manifold ContDiff

namespace RiemannSurfaceField

section curve

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

variable (X : CompactRiemannSurface)

variable {X}

/-- A quotient of coordinates that is a local coordinate at some point is transcendental. -/
theorem transcendental_quot {n : ℕ} {F : X.X → X.X → Fin (n + 1) → ℂ} (hF : IsEmbedding F) {p : X.X} {i l : Fin (n + 1)}
    (h1 : orderAt (ratio F i l - fun _ => F p p i / F p p l) p = 1) : Transcendental ℂ (hF.quot i l) := by
  intro hal
  have hp : MeroFun.ordAt p ∈ curvePoints ℂ (MeroFun X.X) := hF.field_and_points.2.2 ▸ ⟨p, rfl⟩
  refine FunctionPoints.IsCurveOn.transcendental hp (x := hF.quot i l - algebraMap ℂ (MeroFun X.X) (F p p i / F p p l)) ?_
    (hal.sub (isAlgebraic_algebraMap _))
  exact ne_of_eq_of_ne (congrArg WithTop.untop₀ h1) one_ne_zero

end curve

end RiemannSurfaceField
