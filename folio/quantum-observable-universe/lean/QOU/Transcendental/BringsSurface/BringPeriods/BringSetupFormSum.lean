/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.LoopIntegral
import QOU.Transcendental.BringsSurface.BringPeriods.LatticeOfFunctionals
import QOU.Transcendental.BringsSurface.BringPeriods.PathIntegrals

/-!
# A linear combination of forms of linear forms

Archimedean step: T2 `BringSetup.form_sum`
-/

set_option autoImplicit false

open Finset

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open QOU.Brings.CurveChambers QOU.Brings.ChamberTable QOU.Core.AngledGluing MathlibExt.FormPrimitive

open BringPolarizationForm BringJacobianIsogeny BringJacobianProduct

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface} {B : BringSetup X} (I : ChamberIntegrals B)

theorem BringSetup.form_sum (B : BringSetup X) (b : Fin 4 → ℂ) (N : Fin 4 → Fin 5 → ℂ) :
    ∑ c, b c • form B.F B.r (N c) = form B.F B.r fun i => ∑ c, b c * N c i := by
  funext x
  refine ContinuousLinearMap.ext_ring (R₁ := ℂ) (M₁ := ℂ) ?_
  have h9 : ∀ T : Fin 4 → ℂ →L[ℂ] ℂ, (∑ j, T j) 1 = ∑ j, T j 1 := fun T =>
    ContinuousLinearMap.sum_apply _ _ _
  rw [Finset.sum_apply]
  refine (h9 fun c => b c • form B.F B.r (N c) x).trans ?_
  show ∑ c, b c * (((∑ i, N c i * B.F x x i) * B.r x) * 1) =
    ((∑ i, (∑ c, b c * N c i) * B.F x x i) * B.r x) * 1
  simp only [Fin.sum_univ_four, Fin.sum_univ_five]
  ring

end RiemannSurfaceField
