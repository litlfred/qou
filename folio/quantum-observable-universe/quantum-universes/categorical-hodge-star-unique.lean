import QOU.Core.Basic
import QOU.Core.Structures
import Mathlib.RingTheory.Kaehler.Basic
import Mathlib.RingTheory.Derivation.Basic
import Mathlib.LinearAlgebra.Dual.Defs


/-!
# QOU.CategoricalHodgeStar.unique — uniqueness of the categorical Hodge star

Given ∫_A and vol, ⋆ is uniquely determined by the wedge pairing
non-degeneracy.

LaTeX: `\label{prop:categorical-hodge-star-unique}`

## Honest statement (2026-06-09 axiom audit)

The previous version asserted
`axiom : Subsingleton (CatHodgeInvolution X)`, which is **false**: the
structure carries a free data field `star : X ⟶ X` constrained only by
involutivity, and any object with two distinct involutions gives
distinct instances.

What *is* provable — with no axiom — is extensionality at the level the
structure actually supports: the involution morphism determines the
whole structure, since `star_sq` is propositional.  The narrative's
stronger claim (⋆ pinned by the wedge pairing + volume form) needs the
pairing data, which `CatHodgeInvolution` (imported here from the
`QOU` library) does not yet carry; adding a `pairing`/`vol` field and
deriving `star` from non-degeneracy is the open structure refactor.

## References

- [leitner2026] §1-quantum-universes/categorical-hodge-star-unique
- [kock2004] Frobenius Algebras and 2D TQFT, Ch 2
-/

namespace QOU

universe u v

/-- **Uniqueness of the categorical Hodge star (proved).**

    Two `CatHodgeInvolution X` terms with the same underlying involution
    morphism coincide: involutivity is propositional, so the `star`
    field is the whole content.  This replaces a false
    `Subsingleton (CatHodgeInvolution X)` axiom (the `star` field is
    free data) with the extensionality the structure genuinely
    supports. -/
-- Ref: [kock2004] Frobenius Algebras and 2D TQFT, Ch 2
theorem CategoricalHodgeStar.unique
    {C : Type u} [CategoryTheory.Category.{v} C]
    (X : C) (h₁ h₂ : CatHodgeInvolution X)
    (hstar : h₁.star = h₂.star) : h₁ = h₂ := by
  cases h₁
  cases h₂
  subst hstar
  rfl

/-- **Uniqueness of the Hodge star** ([`prop:categorical-hodge-star-unique`]):
    if the wedge pairing is non-degenerate in its second argument, two
    linear maps satisfying the defining identity coincide.

    The pairing `ε : X →ₗ[R] Y →ₗ[R] W` takes values in an arbitrary
    `R`-module `W`; in the proposition `X = Ω^k(A)`, `Y = Ω^{n-k}(A)`,
    `W = Ω^n(A)`, `ε α γ = α ∧ γ` and `g α β = ∫_A(α^* · β) vol`, so the
    hypothesis `hε` is exactly the statement's `Ω^n`-valued
    non-degeneracy ("`α ∧ γ = 0` for every `α` forces `γ = 0`"). -/
-- Ref: [leitner2026] quantum-universes/categorical-hodge-star-unique-proof.md
theorem CategoricalHodgeStar.unique_of_nondegenerate {R X Y W : Type*} [CommRing R]
    [AddCommGroup X] [Module R X] [AddCommGroup Y] [Module R Y]
    [AddCommGroup W] [Module R W]
    (ε : X →ₗ[R] Y →ₗ[R] W) (hε : ∀ y : Y, (∀ α : X, ε α y = 0) → y = 0)
    (g : X →ₗ[R] X →ₗ[R] W) (star₁ star₂ : X →ₗ[R] Y)
    (h₁ : ∀ α β, ε α (star₁ β) = g α β) (h₂ : ∀ α β, ε α (star₂ β) = g α β) :
    star₁ = star₂ := by
  ext β
  rw [← sub_eq_zero]
  apply hε
  intro α
  rw [map_sub, h₁, h₂, sub_self]

end QOU
