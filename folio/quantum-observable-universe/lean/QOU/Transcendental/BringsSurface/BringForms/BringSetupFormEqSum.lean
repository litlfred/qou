/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.BringSetup
import QOU.Transcendental.MathlibExt.FormPrimitive.Pullback
import QOU.Transcendental.MathlibExt.FormPrimitive.Sum

/-!
# The form of a linear form is a combination of the forms of the coordinates

Archimedean step: T2 `BringSetup.form_eq_sum`
-/

set_option autoImplicit false

open Equiv

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open QOU.Brings.CurveChambers MathlibExt.FormPrimitive

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface} (B : BringSetup X) {Z : Type*} [TopologicalSpace Z]

/-- The form of a linear form is a combination of the forms of the coordinates. -/
theorem BringSetup.form_eq_sum (a : Fin 5 → ℂ) :
    form B.F B.r a = ∑ j, a j • form B.F B.r (Pi.single j 1) := by
  funext x
  refine ContinuousLinearMap.ext_ring (R₁ := ℂ) (M₁ := ℂ) ?_
  rw [Finset.sum_apply]
  have h : ∀ T : Fin 5 → ℂ →L[ℂ] ℂ, (∑ j, T j) 1 = ∑ j, T j 1 := fun T =>
    ContinuousLinearMap.sum_apply _ _ _
  refine Eq.trans ?_ (h fun j => a j • form B.F B.r (Pi.single j 1) x).symm
  show ((∑ i, a i * B.F x x i) * B.r x) * 1 =
    ∑ j, a j * (((∑ i, (Pi.single j 1 : Fin 5 → ℂ) i * B.F x x i) * B.r x) * 1)
  simp only [Pi.single_apply, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ,
    ite_true, mul_one, Finset.sum_mul, mul_assoc]

end RiemannSurfaceField
