/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.BringSetupLinearIndependentNormCoeff
import MathlibExt.BringNormalizedCoefficients
import MathlibExt.BringPolarizationForm
import QOU.Transcendental.BringsSurface.BringForms.BringSetup

/-!
# The normalized basis of the holomorphic forms on Bring's curve

The forms with the coefficients `normCoeff β⁻¹ c`, `c < 4`, are a basis of the holomorphic forms.
Over the curves with the integrals `β (a k - a 4)` they have the identity matrix, and over the
curves with the integrals `α (5 a k - Σ a)` they have the matrix `(α / β) P`, `P = 5 - e eᵀ`,
`e = (1, -1, -1, 1)`.

Archimedean step: T3 `BringSetup.normBasis_apply`
-/

set_option autoImplicit false

open Finset

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open BringPolarizationForm

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface}

variable {X : CompactRiemannSurface}

set_option synthInstance.maxHeartbeats 400000 in
/-- **The normalized basis.** -/
noncomputable def BringSetup.normBasis (S : BringSetup X)
    (hfin : Module.finrank ℂ (holomorphicForms X) = 4) {β : ℂ} (hβ : β ≠ 0) :
    Module.Basis (Fin 4) ℂ (holomorphicForms X) :=
  basisOfLinearIndependentOfCardEqFinrank
    (b := fun c => (⟨form S.F S.r (normCoeff β⁻¹ c), S.hol _⟩ : holomorphicForms X))
    (LinearIndependent.of_comp (holomorphicForms X).subtype (S.linearIndependent_normCoeff hβ))
    (by rw [hfin]; rfl)

set_option synthInstance.maxHeartbeats 400000 in
theorem BringSetup.normBasis_apply (S : BringSetup X)
    (hfin : Module.finrank ℂ (holomorphicForms X) = 4) {β : ℂ} (hβ : β ≠ 0) (c : Fin 4) :
    (S.normBasis hfin hβ c).1 = form S.F S.r (normCoeff β⁻¹ c) := by
  rw [BringSetup.normBasis, coe_basisOfLinearIndependentOfCardEqFinrank]

end RiemannSurfaceField
