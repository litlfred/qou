import QOU.Transcendental.MassTheory.BlochRigidity.Derivative.DifferentiableAtOmega
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Complex.RealDeriv
import QOU.MassTheory.BlochRigidity.ComplexAlgebra
import QOU.Core.BlochRigidityAlgebra

/-!
# `Derivative`, step 10 of 13: `anti_comp_mul`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Derivative` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 anti_comp_mul
-/

set_option autoImplicit false

open Complex
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity


/-- Derivative of `x ↦ ω(g x) · c x` and its antilinear part. -/
theorem anti_comp_mul {ω g c : ℂ → ℂ} {g' c' x : ℂ} (hω : DifferentiableAt ℝ ω (g x))
    (hg : HasDerivAt g g' x) (hc : HasDerivAt c c' x) :
    ∃ L : ℂ →L[ℝ] ℂ, HasFDerivAt (fun x => ω (g x) * c x) L x ∧
      L 1 + I * L I = c x * (fderiv ℝ ω (g x) 1 + I * fderiv ℝ ω (g x) I)
        * (starRingEnd ℂ) g' := by
  have h1 := hω.hasFDerivAt.comp x (hg.hasFDerivAt.restrictScalars ℝ)
  have h2 := hc.hasFDerivAt.restrictScalars ℝ
  refine ⟨_, h1.mul h2, ?_⟩
  have ha := anti_eval (fderiv ℝ ω (g x)).toLinearMap g'
  simp only [ContinuousLinearMap.coe_coe] at ha
  simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply,
    ContinuousLinearMap.comp_apply, ContinuousLinearMap.coe_restrictScalars',
    ContinuousLinearMap.smulRight_apply, ContinuousLinearMap.one_apply, smul_eq_mul,
    Function.comp_apply, one_mul]
  have hI2 : I * (ω (g x) * (I * c')) = -(ω (g x) * c') := by
    ring_nf; rw [I_sq]; ring
  simp only [ContinuousLinearMap.toSpanSingleton_apply, smul_eq_mul, mul_one, one_mul] at *
  try rw [show c x * fderiv ℝ ω (g x) (I * g') = c x * (fderiv ℝ ω (g x) (I * g')) from rfl]
  linear_combination c x * ha + hI2


end QOU.Archimedean.BlochRigidity
