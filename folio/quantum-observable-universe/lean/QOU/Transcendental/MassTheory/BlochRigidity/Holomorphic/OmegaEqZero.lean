import QOU.Transcendental.MassTheory.BlochRigidity.Holomorphic.OmegaGrowth

/-!
# `Holomorphic`, step 9 of 10: `omega_eq_zero`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Holomorphic` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Holomorphic.lean`.

Archimedean step: T1 omega_eq_zero
-/

open Complex
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)
namespace QOU.Archimedean.BlochRigidity

variable {φ : ℂ → ℝ}
/-- **Proposition D3c.** If the antiholomorphic part `γ` vanishes, then `ω ≡ 0` on `{0,1}ᶜ`. -/
theorem omega_eq_zero (hφ : ContDiffOn ℝ (⊤ : ℕ∞) φ {0, 1}ᶜ)
    (h5 : ∀ x y : ℂ, x ≠ 0 → x ≠ 1 → y ≠ 0 → y ≠ 1 → x ≠ y →
      φ x - φ y + φ (y / x) - φ ((1 - x⁻¹) / (1 - y⁻¹)) + φ ((1 - x) / (1 - y)) = 0)
    (hinv : ∀ z : ℂ, z ≠ 0 → z ≠ 1 → φ z⁻¹ = -φ z)
    (hone : ∀ z : ℂ, z ≠ 0 → z ≠ 1 → φ (1 - z) = -φ z)
    (hγ : ∀ z : ℂ, z ≠ 0 → z ≠ 1 → gamma φ z = 0) :
    ∀ z : ℂ, z ≠ 0 → z ≠ 1 → omega φ z = 0 := by
  obtain ⟨r, hr, C, hC⟩ := omega_growth hφ h5
  have hd : DifferentiableOn ℂ (bigF φ) {0, 1}ᶜ := by
    have hp : DifferentiableOn ℂ (fun z : ℂ => z * (1 - z)) {0, 1}ᶜ :=
      (differentiable_id.mul ((differentiable_const (1 : ℂ)).sub differentiable_id)).differentiableOn
    exact hp.mul (omega_holo hφ hγ)
  have hz := eq_zero_of_symm_growth hd (fun z h0 h1 => bigF_one_sub hφ hone h0 h1)
    (fun z h0 h1 => bigF_inv hφ hinv h0 h1) (r := min r 1) (C := 2 * max C 0)
    (lt_min hr one_pos) ?_
  · intro z h0 h1
    have h := hz z h0 h1
    simp only [bigF] at h
    have h1' : (1 - z) ≠ 0 := sub_ne_zero.2 (Ne.symm h1)
    rcases mul_eq_zero.1 h with h | h
    · exact absurd h (mul_ne_zero h0 h1')
    · exact h
  intro z h0 hz
  have hzr : ‖z‖ ≤ r := hz.trans (min_le_left _ _)
  have hz1 : ‖z‖ ≤ 1 := hz.trans (min_le_right _ _)
  have h1z : ‖1 - z‖ ≤ 2 := by
    calc ‖1 - z‖ ≤ ‖(1 : ℂ)‖ + ‖z‖ := norm_sub_le _ _
      _ ≤ 2 := by rw [norm_one]; linarith
  calc ‖bigF φ z‖ * Real.sqrt ‖z‖ = ‖1 - z‖ * (‖z * omega φ z‖ * Real.sqrt ‖z‖) := by
        simp only [bigF, norm_mul]; ring
    _ ≤ 2 * max C 0 := mul_le_mul h1z ((hC z h0 hzr).trans (le_max_left _ _))
        (by positivity) (by norm_num)

end QOU.Archimedean.BlochRigidity
