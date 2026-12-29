import QOU.Transcendental.MassTheory.BlochRigidity.Derivative.HasFDerivAtOmega
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Complex.RealDeriv
import QOU.MassTheory.BlochRigidity.ComplexAlgebra
import QOU.Core.BlochRigidityAlgebra

/-!
# `Derivative`, step 8 of 13: `gamma_im`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Derivative` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 gamma_im
-/

set_option autoImplicit false

open Complex
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity


/-- **`γ` is real** (symmetry of the second derivative). -/
theorem gamma_im {φ : ℂ → ℝ} (hφ : ContDiffOn ℝ (⊤ : ℕ∞) φ {0, 1}ᶜ) {z : ℂ}
    (h0 : z ≠ 0) (h1 : z ≠ 1) : (gamma φ z).im = 0 := by
  have hs : IsSymmSndFDerivAt ℝ φ z :=
    (hφ.contDiffAt (isOpen_U.mem_nhds (mem_compl_zero_one.2 ⟨h0, h1⟩))).isSymmSndFDerivAt
      (by simp; (try exact WithTop.coe_le_coe.2 (le_top : ((2 : ℕ∞)) ≤ ⊤)))
  have := hs I 1
  rw [gamma, (hasFDerivAt_omega hφ h0 h1).fderiv]
  simp [this]


end QOU.Archimedean.BlochRigidity
