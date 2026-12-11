import QOU.Transcendental.MassTheory.BlochRigidity.Holomorphic.OmegaOneSub

/-!
# `Holomorphic`, step 4 of 10: `omega_holo`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Holomorphic` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Holomorphic.lean`.

Archimedean step: T1 omega_holo
-/

open Complex
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)
namespace QOU.Archimedean.BlochRigidity

variable {φ : ℂ → ℝ}
/-- **Proposition D2.** If `γ` vanishes on `{0,1}ᶜ`, then `ω` is holomorphic there. -/
theorem omega_holo (hφ : ContDiffOn ℝ (⊤ : ℕ∞) φ {0, 1}ᶜ)
    (hγ : ∀ z : ℂ, z ≠ 0 → z ≠ 1 → gamma φ z = 0) :
    DifferentiableOn ℂ (omega φ) {0, 1}ᶜ := by
  intro z hz
  obtain ⟨hz0, hz1⟩ := mem_compl_zero_one.1 hz
  have hd := differentiableAt_omega hφ hz0 hz1
  refine DifferentiableAt.differentiableWithinAt ?_
  refine (differentiableAt_iff_restrictScalars ℝ hd).2 ⟨((fderiv ℝ (omega φ) z 1
    - I * fderiv ℝ (omega φ) z I) / 2) • ContinuousLinearMap.id ℂ ℂ, ?_⟩
  ext w
  have hg := hγ z hz0 hz1
  simp only [gamma] at hg
  have := rlinear_eq_add_conj (fderiv ℝ (omega φ) z).toLinearMap w
  simp only [ContinuousLinearMap.coe_coe] at this
  simp only [ContinuousLinearMap.coe_restrictScalars', ContinuousLinearMap.coe_smul',
    ContinuousLinearMap.coe_id', Pi.smul_apply, id_eq, smul_eq_mul]
  rw [this, hg, zero_mul, add_zero]

end QOU.Archimedean.BlochRigidity
