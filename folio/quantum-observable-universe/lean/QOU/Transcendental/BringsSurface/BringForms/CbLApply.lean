/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.BringCurveDerivatives
import QOU.Transcendental.BringsSurface.BringForms.ExistsIsPrim
import QOU.Transcendental.BringsSurface.BringForms.FormMem
import QOU.Transcendental.BringsSurface.BringForms.HasMFDerivAtRatio
import QOU.Transcendental.MathlibExt.EllipticUniformization.ExistsLattice
import QOU.Transcendental.MathlibExt.EllipticUniformization.ExistsTorusMap

/-!
# The values of the linear map of the second quotient

Archimedean step: T3 `cbL_apply`
-/

set_option autoImplicit false

open Filter Topology MathlibExt.BringResidueForm

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open MathlibExt.ModularInvariantOrbits MathlibExt.FormPrimitive BringEllipticQuotients

open MathlibExt.SingularModuli (jInv)

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface}

/-- The coordinate `b` as a linear form. -/
def cbL : (Fin 5 → ℂ) →ₗ[ℂ] ℂ where
  toFun := cb
  map_add' v w := by simp only [cb, Pi.add_apply]; ring
  map_smul' c v := by simp only [cb, Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem cbL_apply (v : Fin 5 → ℂ) : cbL v = cb v := rfl

end RiemannSurfaceField
