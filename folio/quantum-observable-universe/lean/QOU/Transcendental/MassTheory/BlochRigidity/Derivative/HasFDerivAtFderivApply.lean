import QOU.Transcendental.MassTheory.BlochRigidity.Derivative.FirstIdentity
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Complex.RealDeriv
import QOU.MassTheory.BlochRigidity.ComplexAlgebra
import QOU.Core.BlochRigidityAlgebra

/-!
# `Derivative`, step 6 of 13: `hasFDerivAt_fderiv_apply`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Derivative` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasFDerivAt_fderiv_apply
-/

set_option autoImplicit false

open Complex
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity


theorem hasFDerivAt_fderiv_apply {φ : ℂ → ℝ} (hφ : ContDiffOn ℝ (⊤ : ℕ∞) φ {0, 1}ᶜ) {z : ℂ}
    (h0 : z ≠ 0) (h1 : z ≠ 1) (v : ℂ) :
    HasFDerivAt (fun z => fderiv ℝ φ z v) ((fderiv ℝ (fderiv ℝ φ) z).flip v) z := by
  have hD : ContDiffOn ℝ (⊤ : ℕ∞) (fderiv ℝ φ) {0, 1}ᶜ :=
    hφ.fderiv_of_isOpen isOpen_U (by simp)
  have hDz : DifferentiableAt ℝ (fderiv ℝ φ) z :=
    (hD.differentiableOn (by simp)).differentiableAt
      (isOpen_U.mem_nhds (mem_compl_zero_one.2 ⟨h0, h1⟩))
  have := hDz.hasFDerivAt.clm_apply (hasFDerivAt_const v z)
  simpa using this


end QOU.Archimedean.BlochRigidity
