import QOU.Transcendental.MassTheory.BlochRigidity.Derivative.GammaIm
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Complex.RealDeriv
import QOU.MassTheory.BlochRigidity.ComplexAlgebra
import QOU.Core.BlochRigidityAlgebra

/-!
# `Derivative`, step 9 of 13: `differentiableAt_omega`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Derivative` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 differentiableAt_omega
-/

set_option autoImplicit false

open Complex
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity


theorem differentiableAt_omega {φ : ℂ → ℝ} (hφ : ContDiffOn ℝ (⊤ : ℕ∞) φ {0, 1}ᶜ) {z : ℂ}
    (h0 : z ≠ 0) (h1 : z ≠ 1) : DifferentiableAt ℝ (omega φ) z :=
  (hasFDerivAt_omega hφ h0 h1).differentiableAt


end QOU.Archimedean.BlochRigidity
