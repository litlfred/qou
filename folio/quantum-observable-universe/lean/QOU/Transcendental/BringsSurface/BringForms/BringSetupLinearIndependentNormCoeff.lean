/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.BringNormalizedCoefficients
import MathlibExt.BringPolarizationForm
import QOU.Transcendental.BringsSurface.BringForms.BringSetup

/-!
# The normalized forms are linearly independent

Archimedean step: T3 `BringSetup.linearIndependent_normCoeff`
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

theorem BringSetup.linearIndependent_normCoeff (S : BringSetup X) {β : ℂ} (hβ : β ≠ 0) :
    LinearIndependent ℂ fun c => form S.F S.r (normCoeff β⁻¹ c) := by
  rw [Fintype.linearIndependent_iff]
  intro g hg c
  have h5 : ∀ x, ∑ i, (∑ c, g c * normCoeff β⁻¹ c i) * S.F x x i = 0 := fun x => by
    have h6 := congrFun hg x
    rw [Finset.sum_apply] at h6
    have h9 : ∀ T : Fin 4 → ℂ →L[ℂ] ℂ, (∑ j, T j) 1 = ∑ j, T j 1 := fun T =>
      ContinuousLinearMap.sum_apply _ _ _
    have h8 : ∑ c, g c * (((∑ i, normCoeff β⁻¹ c i * S.F x x i) * S.r x) * 1) = 0 :=
      (h9 fun c => g c • form S.F S.r (normCoeff β⁻¹ c) x).symm.trans
        (congrArg (fun T : ℂ →L[ℂ] ℂ => T 1) h6)
    refine mul_right_cancel₀ (S.rnz x) ?_
    rw [zero_mul, ← h8]
    simp only [sum_mul, mul_sum, mul_one]
    rw [sum_comm]
    exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by ring
  have h6 := S.nz _ h5 c.castSucc 4
  simp only [normCoeff_castSucc, normCoeff_four, mul_zero, sum_const_zero, mul_ite, sum_ite_eq',
    mem_univ, ite_true] at h6
  have h8 : (eOne c : ℂ) ≠ 0 := left_ne_zero_of_mul_eq_one (eOne_mul_self c)
  exact (mul_eq_zero.1 h6).resolve_right (mul_ne_zero h8 (inv_ne_zero hβ))

end RiemannSurfaceField
