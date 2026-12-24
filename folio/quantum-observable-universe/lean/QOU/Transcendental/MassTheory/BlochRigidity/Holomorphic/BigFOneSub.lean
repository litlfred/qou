import QOU.Transcendental.MassTheory.BlochRigidity.Holomorphic.OmegaHolo

/-!
# `Holomorphic`, step 5 of 10: `bigF_one_sub`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Holomorphic` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Holomorphic.lean`.

Archimedean step: T1 bigF_one_sub
-/

open Complex
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)
namespace QOU.Archimedean.BlochRigidity

variable {φ : ℂ → ℝ}
/-- The holomorphic function `F(z) = z (1 - z) ω(z)`. -/
noncomputable def bigF (φ : ℂ → ℝ) (z : ℂ) : ℂ := z * (1 - z) * omega φ z

theorem bigF_one_sub (hφ : ContDiffOn ℝ (⊤ : ℕ∞) φ {0, 1}ᶜ)
    (hone : ∀ z : ℂ, z ≠ 0 → z ≠ 1 → φ (1 - z) = -φ z) {z : ℂ} (hz0 : z ≠ 0) (hz1 : z ≠ 1) :
    bigF φ (1 - z) = bigF φ z := by
  simp only [bigF, omega_one_sub hφ hone hz0 hz1]; ring

end QOU.Archimedean.BlochRigidity
