import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep

/-!
# The KZ transport commutes with maps of algebras

If `f : B → A` is a continuous map of Banach algebras and `Ω'_{ab} = f(Ω_{ab})` for `a ≠ b`, then `f` carries the transport of the
KZ connection with residues `Ω` along a half-turn to the one with residues `Ω'`: both solve the same linear equation
with the same initial value.

Archimedean step: T3 `genFundOf_map`
-/

set_option autoImplicit false

open Set

namespace KZHolonomy

variable {m : ℕ} {A B : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A] [NormedRing B] [NormedAlgebra ℂ B]
  [CompleteSpace B]

theorem genFundOf_map (f : B →ₐ[ℂ] A) (hf : Continuous f) {Ω : Fin (m + 1) → Fin (m + 1) → B}
    {Ω' : Fin (m + 1) → Fin (m + 1) → A} (h : ∀ a b, a ≠ b → Ω' a b = f (Ω a b)) (hΩ : General.FourT Ω)
    (hΩ' : General.FourT Ω') (κ : ℂ) (j : Fin m) :
    genFundOf hΩ' κ j 1 = f (genFundOf hΩ κ j 1) := by
  let F : B →L[ℝ] A := ⟨f.toLinearMap.restrictScalars ℝ, hf⟩
  have hform : ∀ z v, kzFormOf Ω' κ z v = f (kzFormOf Ω κ z v) := fun z v => by
    rw [kzFormOf_apply, kzFormOf_apply, map_smul]
    simp only [General.kzOpOf, map_sum, map_smul]
    refine congrArg _ (Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_)
    by_cases hab : a = b
    · rw [hab, dlogPair, sub_self, zero_div, zero_smul, zero_smul]
    · rw [h a b hab]
  have hU := genFundOf_spec hΩ κ j
  refine (genFundOf_spec hΩ' κ j).eqOn (V := fun t => f (genFundOf hΩ κ j t)) (continuousOn_genCoeffOf hΩ' κ j)
    ⟨?_, fun t ht => ?_⟩ ⟨zero_le_one, le_rfl⟩
  · change f (genFundOf hΩ κ j 0) = 1
    rw [hU.1, map_one]
  · refine (F.hasFDerivAt.comp_hasDerivWithinAt t (hU.2 t ht)).congr_deriv ?_
    change f (kzFormOf Ω κ (genPath j t) (genPath' j t) * genFundOf hΩ κ j t) =
      kzFormOf Ω' κ (genPath j t) (genPath' j t) * f (genFundOf hΩ κ j t)
    rw [map_mul, hform]

end KZHolonomy
