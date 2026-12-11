import QOU.Transcendental.MassTheory.BlochRigidity.Rigidity.GammaSubMul

/-!
# `Rigidity`, step 3 of 4: `eq_zero_of_k_eq_zero`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Rigidity` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Rigidity.lean`.

Archimedean step: T1 eq_zero_of_k_eq_zero
-/

open Complex
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)
namespace QOU.Archimedean.BlochRigidity
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

variable {φ D : ℂ → ℝ}
/-- A solution with vanishing constant `k` vanishes. -/
theorem eq_zero_of_k_eq_zero (hφ : ContDiffOn ℝ (⊤ : ℕ∞) φ {0, 1}ᶜ) (hs : BlochSymmetric φ)
    (h5 : SuslinFiveTerm φ)
    (hk : ∀ z : ℂ, z ≠ 0 → z ≠ 1 → (gamma φ z).re * normSq z * normSq (1 - z) = 0) :
    ∀ z : ℂ, z ≠ 0 → z ≠ 1 → φ z = 0 := by
  refine eq_zero_of_gamma_eq_zero hφ h5 hs.inv
    (fun z h0 h1 => one_sub_odd hs.inv hs.conj h5 h0 h1) ?_
  intro z h0 h1
  have hN : normSq z * normSq (1 - z) ≠ 0 :=
    mul_ne_zero (normSq_eq_zero.not.2 h0) (normSq_eq_zero.not.2 (sub_ne_zero.2 (Ne.symm h1)))
  have hre : (gamma φ z).re = 0 := by
    have := hk z h0 h1
    rw [mul_assoc] at this
    exact (mul_eq_zero.1 this).resolve_right hN
  exact Complex.ext hre (gamma_im hφ h0 h1)

end QOU.Archimedean.BlochRigidity
