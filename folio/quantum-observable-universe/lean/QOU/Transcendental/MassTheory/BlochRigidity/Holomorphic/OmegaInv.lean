import QOU.Transcendental.MassTheory.BlochRigidity.Holomorphic.OmegaCompOfEventuallyEq

/-!
# `Holomorphic`, step 2 of 10: `omega_inv`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Holomorphic` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Holomorphic.lean`.

Archimedean step: T1 omega_inv
-/

open Complex
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)
namespace QOU.Archimedean.BlochRigidity

variable {φ : ℂ → ℝ}
/-- Inversion: `ω(z⁻¹) = z² ω(z)`. -/
theorem omega_inv (hφ : ContDiffOn ℝ (⊤ : ℕ∞) φ {0, 1}ᶜ)
    (hinv : ∀ z : ℂ, z ≠ 0 → z ≠ 1 → φ z⁻¹ = -φ z) {z : ℂ} (hz0 : z ≠ 0) (hz1 : z ≠ 1) :
    omega φ z⁻¹ = z ^ 2 * omega φ z := by
  have hi0 : z⁻¹ ≠ 0 := inv_ne_zero hz0
  have hi1 : z⁻¹ ≠ 1 := by rwa [ne_eq, inv_eq_one]
  have hev : (fun w : ℂ => φ w⁻¹) =ᶠ[nhds z] fun w => (-1 : ℝ) * φ w := by
    filter_upwards [isOpen_U.mem_nhds (mem_compl_zero_one.2 ⟨hz0, hz1⟩)] with w hw
    obtain ⟨h0, h1⟩ := mem_compl_zero_one.1 hw
    rw [hinv w h0 h1]; ring
  have := omega_comp_of_eventuallyEq (f := fun w => w⁻¹) (differentiableAt_of_U hφ hi0 hi1)
    (differentiableAt_of_U hφ hz0 hz1) (hasDerivAt_inv hz0) hev
  have hz2 : z ^ 2 ≠ 0 := pow_ne_zero 2 hz0
  push_cast at this
  calc omega φ z⁻¹ = (omega φ z⁻¹ * -(z ^ 2)⁻¹) * (-z ^ 2) := by field_simp
    _ = z ^ 2 * omega φ z := by rw [this]; ring

end QOU.Archimedean.BlochRigidity
