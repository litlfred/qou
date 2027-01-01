import QOU.Transcendental.MassTheory.BlochRigidity.Abstract.MixedIdentityS
import QOU.Transcendental.MassTheory.BlochRigidity.Derivative
import QOU.Transcendental.MassTheory.BlochRigidity.Derivative.GammaNormSqEqMulIm
import QOU.Core.BlochRigidityAlgebra
import Mathlib.Analysis.Analytic.Constructions
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Analysis.Normed.Module.Connected
import QOU.Transcendental.MassTheory.BlochRigidity.Growth
import QOU.Transcendental.MassTheory.BlochRigidity.Vanishing
import QOU.Transcendental.MassTheory.BlochSuslinComplex
import QOU.Transcendental.MassTheory.BlochSuslinComplex.Figure8FromRigidity

/-!
# `Abstract`, step 10 of 23: `gammaS_normSq_eq_mul_im`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Abstract` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 gammaS_normSq_eq_mul_im
-/

set_option autoImplicit false

open Complex Filter Topology
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

namespace DolbeaultStructure
variable (S : DolbeaultStructure)
variable {S} {φ : ℂ → ℝ}

/-- **D1, abstract.** `Re γ · |z|²|1-z|² = k · Im z`. -/
theorem gammaS_normSq_eq_mul_im (hΦ : ∀ z, z ≠ 0 → z ≠ 1 → S.mem z (fun w => (φ w : ℂ)))
    (h5 : ∀ x y : ℂ, x ≠ 0 → x ≠ 1 → y ≠ 0 → y ≠ 1 → x ≠ y →
      φ x - φ y + φ (y / x) - φ ((1 - x⁻¹) / (1 - y⁻¹)) + φ ((1 - x) / (1 - y)) = 0) :
    ∃ k : ℝ, ∀ z : ℂ, z ≠ 0 → z ≠ 1 →
      (S.gammaS φ z).re * normSq z * normSq (1 - z) = k * z.im := by
  apply mixed_eq_mul_im
  intro x y hx0 hx1 hy0 hy1 hxy
  obtain ⟨a0, a1, b0, b1, c0, c1⟩ := args_ne hx0 hx1 hy0 hy1 hxy
  rw [gammaS_ofReal_re hΦ a0 a1, gammaS_ofReal_re hΦ b0 b1, gammaS_ofReal_re hΦ c0 c1]
  exact mixed_identityS hΦ h5 hx0 hx1 hy0 hy1 hxy


/-! ### Vanishing (D2, D3) against the structure -/


end DolbeaultStructure

end QOU.Archimedean.BlochRigidity
