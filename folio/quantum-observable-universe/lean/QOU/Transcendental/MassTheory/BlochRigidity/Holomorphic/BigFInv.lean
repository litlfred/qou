import QOU.Transcendental.MassTheory.BlochRigidity.Holomorphic.BigFOneSub

/-!
# `Holomorphic`, step 6 of 10: `bigF_inv`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Holomorphic` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Holomorphic.lean`.

Archimedean step: T1 bigF_inv
-/

open Complex
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)
namespace QOU.Archimedean.BlochRigidity

variable {φ : ℂ → ℝ}
theorem bigF_inv (hφ : ContDiffOn ℝ (⊤ : ℕ∞) φ {0, 1}ᶜ)
    (hinv : ∀ z : ℂ, z ≠ 0 → z ≠ 1 → φ z⁻¹ = -φ z) {z : ℂ} (hz0 : z ≠ 0) (hz1 : z ≠ 1) :
    bigF φ z⁻¹ * z = -bigF φ z := by
  simp only [bigF, omega_inv hφ hinv hz0 hz1]
  field_simp
  ring

end QOU.Archimedean.BlochRigidity
