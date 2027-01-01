import QOU.Transcendental.MassTheory.BlochRigidity.Abstract.OmegaSEqZero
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
# `Abstract`, step 18 of 23: `eq_zero_of_gammaS_eq_zero`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Abstract` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 eq_zero_of_gammaS_eq_zero
-/

set_option autoImplicit false

open Complex Filter Topology
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity

namespace DolbeaultStructure
variable (S : DolbeaultStructure)
variable {S} {φ : ℂ → ℝ}

/-- **D3, abstract (closing).** If `γ` vanishes, then `φ ≡ 0` on `{0,1}ᶜ`. Both coordinates of
`d φ` vanish (`∂̄φ = conj ∂φ` for real `φ`), so the `const` axiom makes `φ` constant, and
inversion-oddness makes the constant `0`. -/
theorem eq_zero_of_gammaS_eq_zero (hΦ : ∀ z, z ≠ 0 → z ≠ 1 → S.mem z (fun w => (φ w : ℂ)))
    (h5 : ∀ x y : ℂ, x ≠ 0 → x ≠ 1 → y ≠ 0 → y ≠ 1 → x ≠ y →
      φ x - φ y + φ (y / x) - φ ((1 - x⁻¹) / (1 - y⁻¹)) + φ ((1 - x) / (1 - y)) = 0)
    (hinv : ∀ z : ℂ, z ≠ 0 → z ≠ 1 → φ z⁻¹ = -φ z)
    (hone : ∀ z : ℂ, z ≠ 0 → z ≠ 1 → φ (1 - z) = -φ z)
    (hγ : ∀ z : ℂ, z ≠ 0 → z ≠ 1 → S.gammaS φ z = 0) :
    ∀ z : ℂ, z ≠ 0 → z ≠ 1 → φ z = 0 := by
  have hω := omegaS_eq_zero hΦ h5 hinv hone hγ
  have hrank : 1 < Module.rank ℝ ℂ := by rw [Complex.rank_real_complex]; norm_num
  have hpc : IsPathConnected ({0, 1}ᶜ : Set ℂ) :=
    (Set.toFinite _).countable.isPathConnected_compl_of_one_lt_rank hrank
  have hd : ∀ z ∈ ({0, 1}ᶜ : Set ℂ), S.mem z (fun w => (φ w : ℂ))
      ∧ S.d (fun w => (φ w : ℂ)) z = 0 := by
    intro z hz
    obtain ⟨h0, h1⟩ := mem_compl_zero_one.1 hz
    refine ⟨hΦ z h0 h1, S.toFrame.ext_coord ?_ ?_⟩
    · rw [map_zero]; exact hω z h0 h1
    · rw [map_zero]
      have := S.dzb_of_real (hΦ z h0 h1) (fun v => Complex.conj_ofReal _)
      simp only [dzb] at this
      rw [this]
      have h' := hω z h0 h1
      simp only [omegaS] at h'
      rw [h', map_zero]
  have h2 : (2 : ℂ) ∈ ({0, 1}ᶜ : Set ℂ) := mem_compl_zero_one.2 ⟨by norm_num, by norm_num⟩
  have hc : ∀ z ∈ ({0, 1}ᶜ : Set ℂ), φ z = φ 2 := fun z hz =>
    Complex.ofReal_injective (S.const isOpen_U hpc.isConnected.isPreconnected hd z hz 2 h2)
  have hi : (2 : ℂ)⁻¹ ∈ ({0, 1}ᶜ : Set ℂ) := mem_compl_zero_one.2 ⟨by norm_num, by norm_num⟩
  have h22 : φ 2 = 0 := by
    have e1 := hinv 2 (by norm_num) (by norm_num)
    rw [hc _ hi] at e1
    linarith
  intro z h0 h1
  rw [hc z (mem_compl_zero_one.2 ⟨h0, h1⟩), h22]

/-! ### Rigidity conditional on the structure -/


/-- `φ` belongs to the class of `S` on `ℂ ∖ {0,1}`. -/
def InClass (S : DolbeaultStructure) (φ : ℂ → ℝ) : Prop :=
  ∀ z, z ≠ 0 → z ≠ 1 → S.mem z (fun w => (φ w : ℂ))

end DolbeaultStructure

end QOU.Archimedean.BlochRigidity
