import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.GenFundOfMap

/-!
# KZ transports of intertwined residues are intertwined

Let `Ω`, `Ω'` be residues in two Banach algebras `A`, `B`, and `S` a closed subalgebra of `A × B` that contains
`(Ω_{ab}, Ω'_{ab})` for all `a ≠ b`. Then `S` contains the pair of the transports of the two KZ connections along a
half-turn. Take `S = {(x, y) : T x = y T}` for a linear map `T`: an intertwiner of the residues intertwines the
monodromies.

*Proof.* The pairs `(Ω_{ab}, Ω'_{ab})` are residues in `S`. Its two projections carry their transport to those of `Ω`
and `Ω'` (`genFundOf_map`). ∎

Archimedean step: T3 `genFundOf_mem`
-/

set_option autoImplicit false

namespace KZHolonomy

open General

variable {m : ℕ} {A B : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A] [NormedRing B] [NormedAlgebra ℂ B]
  [CompleteSpace B]

theorem genFundOf_mem {S : Subalgebra ℂ (A × B)} (hS : IsClosed (S : Set (A × B)))
    {Ω : Fin (m + 1) → Fin (m + 1) → A} {Ω' : Fin (m + 1) → Fin (m + 1) → B} (hΩ : FourT Ω) (hΩ' : FourT Ω')
    (h : ∀ a b, a ≠ b → (Ω a b, Ω' a b) ∈ S) (κ : ℂ) (j : Fin m) :
    (genFundOf hΩ κ j 1, genFundOf hΩ' κ j 1) ∈ S := by
  have : CompleteSpace S := hS.completeSpace_coe
  let w : Fin (m + 1) → Fin (m + 1) → S := fun a b => if hab : a = b then 0 else ⟨_, h a b hab⟩
  have w_ne : ∀ {a b} (hab : a ≠ b), w a b = ⟨_, h a b hab⟩ := fun hab => dif_neg hab
  have w_self : ∀ a, w a a = 0 := fun a => dif_pos rfl
  have hw : FourT w := by
    refine ⟨fun a b => ?_, fun a b c d h1 h2 h3 h4 => ?_, fun a b d h1 h2 h3 => ?_⟩
    · by_cases hab : a = b
      · rw [hab]
      · rw [w_ne hab, w_ne (Ne.symm hab)]
        exact Subtype.ext (Prod.ext (hΩ.symm a b) (hΩ'.symm a b))
    · by_cases hab : a = b
      · rw [hab, w_self]; exact Commute.zero_left _
      by_cases hcd : c = d
      · rw [hcd, w_self]; exact Commute.zero_right _
      rw [w_ne hab, w_ne hcd]
      exact Subtype.ext (Prod.ext (hΩ.disj a b c d h1 h2 h3 h4).eq (hΩ'.disj a b c d h1 h2 h3 h4).eq)
    · rw [w_ne h1, w_ne h2, w_ne h3]
      exact Subtype.ext (Prod.ext (hΩ.tri a b d h1 h2 h3).eq (hΩ'.tri a b d h1 h2 h3).eq)
  have e1 := genFundOf_map ((AlgHom.fst ℂ A B).comp S.val) (continuous_fst.comp continuous_subtype_val)
    (fun a b hab => by rw [w_ne hab]; rfl) hw hΩ κ j
  have e2 := genFundOf_map ((AlgHom.snd ℂ A B).comp S.val) (continuous_snd.comp continuous_subtype_val)
    (fun a b hab => by rw [w_ne hab]; rfl) hw hΩ' κ j
  have : (genFundOf hΩ κ j 1, genFundOf hΩ' κ j 1) = (genFundOf hw κ j 1 : S) := Prod.ext e1 e2
  rw [this]
  exact Subtype.property _

end KZHolonomy
