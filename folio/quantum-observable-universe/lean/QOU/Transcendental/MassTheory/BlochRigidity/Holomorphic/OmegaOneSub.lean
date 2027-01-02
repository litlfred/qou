import QOU.Transcendental.MassTheory.BlochRigidity.Holomorphic.OmegaInv

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `Holomorphic`, step 3 of 10: `omega_one_sub`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Holomorphic` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Holomorphic.lean`.

Archimedean step: T1 omega_one_sub
-/

open Complex
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)
namespace QOU.Archimedean.BlochRigidity

variable {φ : ℂ → ℝ}
/-- Reflection: `ω(1 - z) = ω(z)`. -/
theorem omega_one_sub (hφ : ContDiffOn ℝ (⊤ : ℕ∞) φ {0, 1}ᶜ)
    (hone : ∀ z : ℂ, z ≠ 0 → z ≠ 1 → φ (1 - z) = -φ z) {z : ℂ} (hz0 : z ≠ 0) (hz1 : z ≠ 1) :
    omega φ (1 - z) = omega φ z := by
  have h0 : 1 - z ≠ 0 := sub_ne_zero.2 (Ne.symm hz1)
  have h1 : 1 - z ≠ 1 := by intro h; apply hz0; linear_combination -h
  have hev : (fun w : ℂ => φ (1 - w)) =ᶠ[nhds z] fun w => (-1 : ℝ) * φ w := by
    filter_upwards [isOpen_U.mem_nhds (mem_compl_zero_one.2 ⟨hz0, hz1⟩)] with w hw
    obtain ⟨h0, h1⟩ := mem_compl_zero_one.1 hw
    rw [hone w h0 h1]; ring
  have hd : HasDerivAt (fun w : ℂ => 1 - w) (-1) z := by
    exact ((hasDerivAt_const z (1 : ℂ)).sub (hasDerivAt_id z)).congr_deriv (by simp)
  have := omega_comp_of_eventuallyEq (f := fun w => 1 - w) (differentiableAt_of_U hφ h0 h1)
    (differentiableAt_of_U hφ hz0 hz1) hd hev
  push_cast at this
  linear_combination -this

end QOU.Archimedean.BlochRigidity
