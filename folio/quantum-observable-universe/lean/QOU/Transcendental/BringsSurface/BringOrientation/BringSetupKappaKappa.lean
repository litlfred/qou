/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.BringSetup
import QOU.Transcendental.BringsSurface.BringForms.HasMFDerivAtRatio
import QOU.Transcendental.MathlibExt.FormPrimitive.ConjPrimitive

/-!
# The conjugation of the curve is an involution

Archimedean step: T2 `BringSetup.kappa_kappa`
-/

set_option autoImplicit false

open Filter Topology MathlibExt.BringResidueForm Equiv ComplexConjugate

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open QOU.Brings.CurveChambers MathlibExt.FormPrimitive

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface} (B : BringSetup X)

theorem BringSetup.kappa_kappa (x : X.X) : B.S.kappa (B.S.kappa x) = x := by
  obtain ⟨c, -, h1⟩ := B.S.kappa_spec x
  obtain ⟨d, -, h2⟩ := B.S.kappa_spec (B.S.kappa x)
  refine B.model.inj _ _ (d * conj c) (h2.trans ?_)
  rw [h1]
  funext i
  simp only [conjugate, Pi.smul_apply, smul_eq_mul, map_mul, Complex.conj_conj]
  ring

end RiemannSurfaceField
