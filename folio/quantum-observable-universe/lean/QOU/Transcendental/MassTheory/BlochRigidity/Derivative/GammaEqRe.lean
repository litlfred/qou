import QOU.Transcendental.MassTheory.BlochRigidity.Derivative.MixedIdentity
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Complex.RealDeriv
import QOU.MassTheory.BlochRigidity.ComplexAlgebra
import QOU.Core.BlochRigidityAlgebra

/-!
# `Derivative`, step 12 of 13: `gamma_eq_re`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Derivative` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 gamma_eq_re
-/

set_option autoImplicit false

open Complex
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity


theorem gamma_eq_re {φ : ℂ → ℝ} (hφ : ContDiffOn ℝ (⊤ : ℕ∞) φ {0, 1}ᶜ) {z : ℂ}
    (h0 : z ≠ 0) (h1 : z ≠ 1) : (((gamma φ z).re : ℝ) : ℂ) = gamma φ z :=
  Complex.ext (by simp) (by simp [gamma_im hφ h0 h1])


end QOU.Archimedean.BlochRigidity
