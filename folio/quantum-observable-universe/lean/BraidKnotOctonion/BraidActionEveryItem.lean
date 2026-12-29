import BraidKnotOctonion.BraidActionSemisimple

/-!
# The braid action on the tensor powers of a simple object: every item in one theorem

`braid_action_every_item`: the action of the braid group on `X^{⊗(n+1)}`, the formula for its generators,
and the two statements on the symmetric group.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.BraidedTensorPowerAction

open CategoryTheory MonoidalCategory Limits QOU.MathlibExt.Braid
open QOU.HeckeTemperleyLieb.BraidedStrandAction

variable {C : Type*} [Category C] [MonoidalCategory C] [Preadditive C] [MonoidalPreadditive C]

/-- **Every item of the proposition on the braid action.** Let `X` be a non-zero object with a dual in a
semisimple braided category with simple unit. The braid group on `n + 1` strands acts on `X^{⊗(n+1)}` by a
group homomorphism `ρ` to the automorphism group. The first generator is the braiding of the first two
strands, tensored with the identity of the others; the generator `j + 1` on one more strand is `id_X ⊗` the
generator `j`; so `σᵢ` is `id ⊗ c_{X,X} ⊗ id`. With at least two strands, `ρ` does not factor through the
symmetric group when `c_{X,X}² ≠ id`, and it does when `c_{X,X}² = id`. -/
theorem braid_action_every_item [BraidedCategory C] [HasKernels C] [Simple (𝟙_ C)]
    (hsplit : ∀ {A B : C} (f : A ⟶ B) [Mono f], IsSplitMono f)
    {X Y : C} [ExactPairing X Y] (hX : 𝟙 X ≠ 0) :
    ∃ ρ : ∀ n : ℕ, BraidGroup n →* Aut (strandPow X (n + 1)),
      (∀ n : ℕ, (ρ (n + 1) (σ 0)).asIso.hom =
        (α_ X X (strandPow X n)).inv ≫ (β_ X X).hom ▷ strandPow X n ≫ (α_ X X (strandPow X n)).hom) ∧
      (∀ (n : ℕ) (j : Fin n), (ρ (n + 1) (σ j.succ)).asIso.hom = X ◁ (ρ n (σ j)).asIso.hom) ∧
      (∀ n : ℕ, 0 < n → (β_ X X).hom ≫ (β_ X X).hom ≠ 𝟙 _ →
        ¬ ∃ φ : Equiv.Perm (Fin (n + 1)) →* Aut (strandPow X (n + 1)), ρ n = φ.comp (braidPerm n)) ∧
      ∀ n : ℕ, (β_ X X).hom ≫ (β_ X X).hom = 𝟙 _ →
        ∃ φ : Equiv.Perm (Fin (n + 1)) →* Aut (strandPow X (n + 1)), ρ n = φ.comp (braidPerm n) := by
  refine ⟨braidAut X, fun n => ?_, fun n j => ?_, fun n hn hc hφ => ?_, fun n hc => ?_⟩
  · rw [braidAut_σ, cross_zero, headCross_hom]
  · rw [braidAut_σ, braidAut_σ, cross_succ]; rfl
  · exact hc ((braidAut_factors_iff_of_semisimple (Y := Y) hsplit hX hn).1 hφ)
  · exact braidAut_factors_of_symmetric hc n

end QOU.HeckeTemperleyLieb.BraidedTensorPowerAction
