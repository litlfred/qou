import QOU.Transcendental.MassTheory.BlochRigidity.Holomorphic.OmegaEqZero

/-!

The earlier steps of this file are a chain of modules under `Holomorphic/`, one
archimedean step each (issue #12834).

Archimedean step: T1 eq_zero_of_gamma_eq_zero
-/

open Complex
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

variable {φ : ℂ → ℝ}
/-- **Proposition D3 (closing).** If `γ` vanishes, then `φ ≡ 0` on `{0,1}ᶜ`: `dφ = Re(ω dz) = 0`
on a connected open set, so `φ` is constant, and inversion-oddness makes the constant `0`. -/
theorem eq_zero_of_gamma_eq_zero (hφ : ContDiffOn ℝ (⊤ : ℕ∞) φ {0, 1}ᶜ)
    (h5 : ∀ x y : ℂ, x ≠ 0 → x ≠ 1 → y ≠ 0 → y ≠ 1 → x ≠ y →
      φ x - φ y + φ (y / x) - φ ((1 - x⁻¹) / (1 - y⁻¹)) + φ ((1 - x) / (1 - y)) = 0)
    (hinv : ∀ z : ℂ, z ≠ 0 → z ≠ 1 → φ z⁻¹ = -φ z)
    (hone : ∀ z : ℂ, z ≠ 0 → z ≠ 1 → φ (1 - z) = -φ z)
    (hγ : ∀ z : ℂ, z ≠ 0 → z ≠ 1 → gamma φ z = 0) :
    ∀ z : ℂ, z ≠ 0 → z ≠ 1 → φ z = 0 := by
  have hω := omega_eq_zero hφ h5 hinv hone hγ
  have hrank : 1 < Module.rank ℝ ℂ := by rw [Complex.rank_real_complex]; norm_num
  have hpc : IsPathConnected ({0, 1}ᶜ : Set ℂ) :=
    (Set.toFinite _).countable.isPathConnected_compl_of_one_lt_rank hrank
  have hfd : ∀ z ∈ ({0, 1}ᶜ : Set ℂ), fderiv ℝ φ z = 0 := by
    intro z hz
    obtain ⟨h0, h1⟩ := mem_compl_zero_one.1 hz
    refine ContinuousLinearMap.ext fun w => ?_
    rw [fderiv_eq_re, hω z h0 h1]
    simp
  have h2 : (2 : ℂ) ∈ ({0, 1}ᶜ : Set ℂ) := mem_compl_zero_one.2 ⟨by norm_num, by norm_num⟩
  have hc : ∀ z ∈ ({0, 1}ᶜ : Set ℂ), φ z = φ 2 := fun z hz =>
    isOpen_U.is_const_of_fderiv_eq_zero (𝕜 := ℝ) hpc.isConnected.isPreconnected
      (fun w hw => (differentiableAt_of_U hφ (mem_compl_zero_one.1 hw).1
        (mem_compl_zero_one.1 hw).2).differentiableWithinAt) hfd hz h2
  have hi : (2 : ℂ)⁻¹ ∈ ({0, 1}ᶜ : Set ℂ) := mem_compl_zero_one.2 ⟨by norm_num, by norm_num⟩
  have h22 : φ 2 = 0 := by
    have e1 := hinv 2 (by norm_num) (by norm_num)
    rw [hc _ hi] at e1
    linarith
  intro z h0 h1
  rw [hc z (mem_compl_zero_one.2 ⟨h0, h1⟩), h22]

end QOU.Archimedean.BlochRigidity
