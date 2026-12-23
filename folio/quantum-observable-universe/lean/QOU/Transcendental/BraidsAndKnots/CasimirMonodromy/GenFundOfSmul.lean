import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.GenFundOfMap

/-!
# Scaling the residues scales the coupling

`genFundOf_smul`: the half-turn transport for the residues `c Ω` and the coupling `κ` is that for `Ω` and `c κ`.

Archimedean step: T3 `genFundOf_smul`
-/

set_option autoImplicit false

open Set

namespace KZHolonomy

variable {m : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]

theorem genFundOf_smul {Ω Ω' : Fin (m + 1) → Fin (m + 1) → A} {c : ℂ} (h : ∀ a b, a ≠ b → Ω' a b = c • Ω a b)
    (hΩ : General.FourT Ω) (hΩ' : General.FourT Ω') (κ : ℂ) (j : Fin m) :
    genFundOf hΩ' κ j 1 = genFundOf hΩ (c * κ) j 1 := by
  have hform : kzFormOf Ω' κ = kzFormOf Ω (c * κ) := funext fun z => ContinuousLinearMap.ext fun v => by
    rw [kzFormOf_apply, kzFormOf_apply, mul_comm, mul_smul]
    simp only [General.kzOpOf, Finset.smul_sum]
    refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
    by_cases hab : a = b
    · rw [hab, dlogPair, sub_self, zero_div, zero_smul, zero_smul, smul_zero, smul_zero, smul_zero]
    · rw [h a b hab, smul_comm _ c]
  have hU := genFundOf_spec hΩ' κ j
  rw [hform] at hU
  exact hU.eqOn (V := genFundOf hΩ (c * κ) j) (continuousOn_genCoeffOf hΩ (c * κ) j) (genFundOf_spec hΩ (c * κ) j)
    ⟨zero_le_one, le_rfl⟩

end KZHolonomy
