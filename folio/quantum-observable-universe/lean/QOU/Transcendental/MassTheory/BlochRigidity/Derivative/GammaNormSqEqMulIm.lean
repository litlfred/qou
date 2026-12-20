import QOU.Transcendental.MassTheory.BlochRigidity.Derivative.GammaEqRe
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Complex.RealDeriv
import QOU.MassTheory.BlochRigidity.ComplexAlgebra
import QOU.Core.BlochRigidityAlgebra

/-!
# `Derivative`, step 13 of 13: `gamma_normSq_eq_mul_im`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Derivative` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 gamma_normSq_eq_mul_im
-/

set_option autoImplicit false

open Complex
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity


/-- **D1 + algebra.** For a smooth five-term solution, the real coefficient
`β = Re γ` (by construction `2γ = Δφ`, the Laplacian) satisfies `β(z)·|z|²·|1-z|² = k · Im z` on `ℂ ∖ {0,1}`. -/
theorem gamma_normSq_eq_mul_im {φ : ℂ → ℝ} (hφ : ContDiffOn ℝ (⊤ : ℕ∞) φ {0, 1}ᶜ)
    (h5 : ∀ x y : ℂ, x ≠ 0 → x ≠ 1 → y ≠ 0 → y ≠ 1 → x ≠ y →
      φ x - φ y + φ (y / x) - φ ((1 - x⁻¹) / (1 - y⁻¹)) + φ ((1 - x) / (1 - y)) = 0) :
    ∃ k : ℝ, ∀ z : ℂ, z ≠ 0 → z ≠ 1 →
      (gamma φ z).re * normSq z * normSq (1 - z) = k * z.im := by
  apply mixed_eq_mul_im
  intro x y hx0 hx1 hy0 hy1 hxy
  obtain ⟨a0, a1, b0, b1, c0, c1⟩ := args_ne hx0 hx1 hy0 hy1 hxy
  rw [gamma_eq_re hφ a0 a1, gamma_eq_re hφ b0 b1, gamma_eq_re hφ c0 c1]
  exact mixed_identity hφ h5 hx0 hx1 hy0 hy1 hxy


end QOU.Archimedean.BlochRigidity
