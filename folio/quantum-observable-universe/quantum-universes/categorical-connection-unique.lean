import QOU.Core.Basic
import QOU.Core.GaugeTheory
import Mathlib.RingTheory.Kaehler.Basic
import Mathlib.RingTheory.Derivation.Basic
import Mathlib.LinearAlgebra.Dual.Defs


/-!
# QOU.CategoricalConnection.unique_up_to_gauge — uniqueness up to gauge

Connections form an affine space over Ω¹(A) ⊗ Ad(A).

LaTeX: `\label{prop:categorical-connection-unique}`

## Honest statement (2026-06-09 axiom audit)

The previous version asserted
`axiom : Subsingleton (CategoricalConnection C fh)`, which is **false**:
the structure has free data fields (`Omega1 : C` itself, plus
`leibniz_rhs` constrained only through `leibniz`), so distinct
instances exist in any category with two objects.

What *is* provable — with no axiom — is the determination the Leibniz
rule genuinely provides: fixing the gauge data (the 1-form object
`Omega1` and the Leibniz right-hand side), the connection morphism is
unique whenever the multiplication `μ` is an epimorphism, since
`leibniz` pins `μ ≫ ∇`.  The full affine-torsor statement (difference
of two connections is an `Ad(A)`-valued 1-form) requires a preadditive
monoidal category to even *state* the difference; recording that
torsor structure is the open refactor.  `CategoricalConnection` is
imported here from the `QOU` library.

## References

- [leitner2026] §1-quantum-universes/categorical-connection-unique
- [kock2004] Frobenius Algebras and 2D TQFT, Ch 2
-/

namespace QOU

open CategoryTheory
open MonoidalCategory

universe u v

/-- **Uniqueness of categorical connections up to gauge (proved,
    conditional on `Epi fh.mul`).**

    Two `CategoricalConnection C fh` instances with the same 1-form
    object and the same Leibniz right-hand side (after `eqToHom`
    transport) have the same connection morphism, provided the
    multiplication is an epimorphism: the Leibniz rule `μ ≫ ∇ = rhs`
    then cancels.  This replaces a false
    `Subsingleton (CategoricalConnection C fh)` axiom (free fields
    admit distinct instances) with the determination the Leibniz rule
    genuinely provides. -/
-- Ref: [kock2004] Frobenius Algebras and 2D TQFT, Ch 2
theorem CategoricalConnection.unique_up_to_gauge
    {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
    (fh : FrobeniusHopfData C) [Epi fh.mul]
    (D₁ D₂ : CategoricalConnection C fh)
    (hΩ : D₁.Omega1 = D₂.Omega1)
    (hrhs : D₁.leibniz_rhs ≫ (fh.obj ◁ eqToHom hΩ) = D₂.leibniz_rhs) :
    D₁.nabla ≫ (fh.obj ◁ eqToHom hΩ) = D₂.nabla := by
  rw [← cancel_epi fh.mul, ← Category.assoc, D₁.leibniz, hrhs, D₂.leibniz]

/-- **Connections form an affine space over derivations**
    ([`prop:categorical-connection-unique`]): any two connections differ by
    exactly one derivation. -/
-- Ref: [leitner2026] quantum-universes/categorical-connection-unique-proof.md
theorem CategoricalConnection.unique_up_to_derivation {R A M : Type*} [CommRing R]
    [CommRing A] [Algebra R A] [AddCommGroup M] [Module A M] [Module R M]
    [IsScalarTower R A M] (c₁ c₂ : Derivation R A M) :
    ∃! ω : Derivation R A M, c₂ = c₁ + ω :=
  ⟨c₂ - c₁, by abel, fun ω h => by rw [h]; abel⟩

/-- The Leibniz rule `f(ab) = f(a)·b + a·f(b)` for a map `f : A → M` into a
    bimodule, with the left and right actions given as additive maps
    `lmul a = (a · _)` and `rmul b = (_ · b)`.  No commutativity of `A` is
    assumed. -/
def IsLeibnizMap {A M : Type*} [Mul A] [AddCommGroup M]
    (lmul rmul : A → M →+ M) (f : A → M) : Prop :=
  ∀ a b, f (a * b) = rmul b (f a) + lmul a (f b)

/-- **Connections form an affine space over derivations**
    (`prop:categorical-connection-unique`), for a possibly noncommutative `A`
    and a bimodule `M` (here `M = A ⊗ Ω¹(A)`).  If `∇₁, ∇₂` satisfy the
    Leibniz rule then so does `∇₂ − ∇₁`; adding a Leibniz map to `∇₁` gives a
    Leibniz map; and there is exactly one Leibniz map `ω` with `∇₂ = ∇₁ + ω`. -/
-- Ref: [leitner2026] quantum-universes/categorical-connection-unique
theorem CategoricalConnection.affine_over_derivations {A M : Type*} [Mul A] [AddCommGroup M]
    (lmul rmul : A → M →+ M) (n₁ n₂ : A → M)
    (h₁ : IsLeibnizMap lmul rmul n₁) (h₂ : IsLeibnizMap lmul rmul n₂) :
    IsLeibnizMap lmul rmul (n₂ - n₁) ∧
    (∀ ω, IsLeibnizMap lmul rmul ω → IsLeibnizMap lmul rmul (n₁ + ω)) ∧
    ∃! ω : A → M, IsLeibnizMap lmul rmul ω ∧ n₂ = n₁ + ω := by
  have hdiff : IsLeibnizMap lmul rmul (n₂ - n₁) := by
    intro a b
    simp only [Pi.sub_apply, h₁ a b, h₂ a b, map_sub]
    abel
  refine ⟨hdiff, fun ω hω a b => ?_, ⟨n₂ - n₁, ⟨hdiff, by abel⟩, ?_⟩⟩
  · simp only [Pi.add_apply, h₁ a b, hω a b, map_add]
    abel
  · rintro ω ⟨-, rfl⟩
    abel

end QOU
