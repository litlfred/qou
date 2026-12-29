import QOU.Transcendental.MassTheory.BlochRigidity.Abstract.OmegaSGrowth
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
# `Abstract`, step 17 of 23: `omegaS_eq_zero`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Abstract` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 omegaS_eq_zero
-/

set_option autoImplicit false

open Complex Filter Topology
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

namespace DolbeaultStructure
variable (S : DolbeaultStructure)
variable {S} {φ : ℂ → ℝ}

/-- **D3c, abstract.** If `γ` vanishes, then `ω ≡ 0` on `{0,1}ᶜ`. The function
`F = z(1-z)ω` is holomorphic with the two symmetries and a growth bound; the class-free
theorem `eq_zero_of_symm_growth` (removable singularities and Liouville) kills it. -/
theorem omegaS_eq_zero (hΦ : ∀ z, z ≠ 0 → z ≠ 1 → S.mem z (fun w => (φ w : ℂ)))
    (h5 : ∀ x y : ℂ, x ≠ 0 → x ≠ 1 → y ≠ 0 → y ≠ 1 → x ≠ y →
      φ x - φ y + φ (y / x) - φ ((1 - x⁻¹) / (1 - y⁻¹)) + φ ((1 - x) / (1 - y)) = 0)
    (hinv : ∀ z : ℂ, z ≠ 0 → z ≠ 1 → φ z⁻¹ = -φ z)
    (hone : ∀ z : ℂ, z ≠ 0 → z ≠ 1 → φ (1 - z) = -φ z)
    (hγ : ∀ z : ℂ, z ≠ 0 → z ≠ 1 → S.gammaS φ z = 0) :
    ∀ z : ℂ, z ≠ 0 → z ≠ 1 → S.omegaS φ z = 0 := by
  obtain ⟨r, hr, C, hC⟩ := omegaS_growth hΦ h5
  set F : ℂ → ℂ := fun z => z * (1 - z) * S.omegaS φ z with hF
  have hd : DifferentiableOn ℂ F {0, 1}ᶜ := by
    have hp : DifferentiableOn ℂ (fun z : ℂ => z * (1 - z)) {0, 1}ᶜ :=
      (differentiable_id.mul ((differentiable_const (1 : ℂ)).sub differentiable_id)).differentiableOn
    exact hp.mul (omegaS_holo hΦ hγ)
  have hsym : ∀ z, z ≠ 0 → z ≠ 1 → F (1 - z) = F z := by
    intro z h0 h1; simp only [hF, omegaS_one_sub hΦ hone h0 h1]; ring
  have hinvF : ∀ z, z ≠ 0 → z ≠ 1 → F z⁻¹ * z = -F z := by
    intro z h0 h1; simp only [hF, omegaS_inv hΦ hinv h0 h1]; field_simp; ring
  have hz := eq_zero_of_symm_growth hd hsym hinvF (r := min r 1) (C := 2 * max C 0)
    (lt_min hr one_pos) ?_
  · intro z h0 h1
    have h := hz z h0 h1
    simp only [hF] at h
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
  calc ‖F z‖ * Real.sqrt ‖z‖ = ‖1 - z‖ * (‖z * S.omegaS φ z‖ * Real.sqrt ‖z‖) := by
        simp only [hF, norm_mul]; ring
    _ ≤ 2 * max C 0 := mul_le_mul h1z ((hC z h0 hzr).trans (le_max_left _ _))
        (by positivity) (by norm_num)

end DolbeaultStructure

end QOU.Archimedean.BlochRigidity
