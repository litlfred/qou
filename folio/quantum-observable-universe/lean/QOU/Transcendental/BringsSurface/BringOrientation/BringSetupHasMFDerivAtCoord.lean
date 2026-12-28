/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringOrientation.BringSetupKappaKappa

/-!
# The derivative of a ratio of two coordinates

Archimedean step: T2 `BringSetup.hasMFDerivAt_coord`
-/

set_option autoImplicit false

open Filter Topology MathlibExt.BringResidueForm Equiv ComplexConjugate

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open QOU.Brings.CurveChambers MathlibExt.FormPrimitive

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface} (B : BringSetup X)

/-- The derivative of a ratio of two coordinates. -/
theorem BringSetup.hasMFDerivAt_coord (π : Perm (Fin 5)) {x : X.X} (h : B.F x x (π 0) ≠ 0) :
    HasMFDerivAt 𝓘(ℂ) 𝓘(ℂ) (fun x => B.F x x (π 1) / B.F x x (π 0)) x
      (((Perm.sign π : ℤ) * (van (B.F x x ∘ π) * B.r x) / B.F x x (π 0) ^ 2) •
        ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ) := by
  have h1 := hasMFDerivAt_ratio B.emb (LinearMap.proj (π 1)) (LinearMap.proj (π 0)) (p := x) h
  rw [← B.res x π]
  convert h1 using 3
  simp only [minor, Function.comp_apply, LinearMap.proj_apply]
  ring

end RiemannSurfaceField
