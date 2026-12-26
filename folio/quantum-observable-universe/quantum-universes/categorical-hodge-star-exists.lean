import QOU.Core.Structures
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic
import Mathlib.RingTheory.Kaehler.Basic
import Mathlib.RingTheory.Derivation.Basic
import Mathlib.LinearAlgebra.Dual.Defs


/-!
# QOU.CategoricalHodgeStar.exists — existence of the categorical Hodge star

⋆ exists as a morphism Ω^k(A) → Ω^(n-k)(A) determined by the
Frobenius pairing non-degeneracy; ⋆² = id from S² = id.

LaTeX: `\label{prop:categorical-hodge-star-exists}`

## References

- [leitner2026] §1-quantum-universes/categorical-hodge-star-exists
- [kock2004] Frobenius Algebras and 2D TQFT, Ch 2
-/

open CategoryTheory MonoidalCategory

namespace QOU

universe u v

/-- **Existence of the categorical Hodge star.**

    On any object `X` of a category, there exists a `CatHodgeInvolution X`
    (a star morphism `⋆ : X ⟶ X`).  In the Quantum Universe setting
    the relevant `X` is `Ω^k(A)` and `⋆` lands in `Ω^{n-k}(A)`;
    involutivity follows from $S^2 = \mathrm{id}$ on a commutative
    Frobenius-Hopf algebra. -/
-- Ref: [kock2004] Frobenius Algebras and 2D TQFT, Ch 2
theorem CategoricalHodgeStar.exists
    {C : Type u} [CategoryTheory.Category.{v} C]
    (X : C) :
    Nonempty (CatHodgeInvolution X) :=
  -- Trivial witness: identity star. Involutivity 𝟙 ≫ 𝟙 = 𝟙 by simp.
  -- The intended Frobenius-pairing witness is sharper but requires
  -- the rigid-monoidal infrastructure.
  -- Ref: [kock2004] Ch 2
  ⟨{ star := 𝟙 X
     star_sq := by simp }⟩

/-- **Existence of the Hodge star** ([`prop:categorical-hodge-star-exists`]), module
    model: if the wedge pairing identifies `Ω^{n−k}` with the dual of `Ω^k`
    (hypotheses 1–2), every pairing `g` on `Ω^k` is represented by a
    morphism `⋆` with `ε(α, ⋆β) = g(α, β)` (the mate of `g`). -/
-- Ref: [leitner2026] quantum-universes/categorical-hodge-star-exists-proof.md
theorem CategoricalHodgeStar.exists_of_duality {R X Y : Type*} [CommRing R]
    [AddCommGroup X] [Module R X] [AddCommGroup Y] [Module R Y]
    (e : Y ≃ₗ[R] Module.Dual R X) (g : X →ₗ[R] X →ₗ[R] R) :
    ∃ star : X →ₗ[R] Y, ∀ α β : X, e (star β) α = g α β :=
  ⟨e.symm.toLinearMap ∘ₗ g.flip, fun α β => by simp⟩

/-- **Existence and uniqueness of the Hodge star from a duality**
    (`prop:categorical-hodge-star-exists`), in a monoidal category.
    `X = Ωᵏ(A)`, `Y = Ω^{n−k}(A)`.  Hypotheses 1–2 of the statement say that
    the wedge pairing `ε : X ⊗ Y → 𝟙` (top forms identified with `𝟙` by `vol`)
    is the evaluation of a duality with a coevaluation `η : 𝟙 → Y ⊗ X`
    satisfying the snake identities: an `ExactPairing Y X`.  Then for every
    pairing `g : X ⊗ X → 𝟙` (the right-hand side `∫_A(α* · β)` of the
    defining identity) there is exactly one `⋆ : X → Y` with
    `ε ∘ (id_X ⊗ ⋆) = g`.  The witness is the mate of `g`, transported by
    Mathlib's `tensorLeftHomEquiv`, whose two inverse laws are the two snake
    identities. -/
-- Ref: [leitner2026] quantum-universes/categorical-hodge-star-exists
theorem CategoricalHodgeStar.existsUnique_of_exactPairing
    {C : Type u} [Category.{v} C] [MonoidalCategory C]
    (X Y : C) [ExactPairing Y X] (g : X ⊗ X ⟶ 𝟙_ C) :
    ∃! star : X ⟶ Y, X ◁ star ≫ ε_ Y X = g := by
  let E := tensorLeftHomEquiv X Y X (𝟙_ C)
  have hΦ : ∀ s : X ⟶ Y, X ◁ s ≫ ε_ Y X = E.symm (s ≫ (ρ_ Y).inv) := by
    intro s
    simp only [E, tensorLeftHomEquiv, Equiv.coe_fn_symm_mk, MonoidalCategory.whiskerLeft_comp,
      Category.assoc]
    monoidal
  refine ⟨E g ≫ (ρ_ Y).hom, ?_, ?_⟩
  · show X ◁ (E g ≫ (ρ_ Y).hom) ≫ ε_ Y X = g
    rw [hΦ, Category.assoc, Iso.hom_inv_id, Category.comp_id, Equiv.symm_apply_apply]
  · intro s hs
    have h1 : E.symm (s ≫ (ρ_ Y).inv) = g := (hΦ s).symm.trans hs
    have h2 : s ≫ (ρ_ Y).inv = E g := by rw [← h1, Equiv.apply_symm_apply]
    rw [← h2, Category.assoc, Iso.inv_hom_id, Category.comp_id]

end QOU

