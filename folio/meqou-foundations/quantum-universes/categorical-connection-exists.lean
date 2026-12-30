import QOU.Core.GaugeTheory
import Mathlib.RingTheory.Kaehler.Basic
import Mathlib.RingTheory.Derivation.Basic
import Mathlib.LinearAlgebra.Dual.Defs


/-!
# QOU.CategoricalConnection.exists — existence of categorical connections

`prop:categorical-connection-exists` is proved in the commutative (module) model by
`CategoricalConnection.exists_kaehler_universal`: the de Rham differential
`d : A → Ω[A⁄R]` satisfies the Leibniz rule, is universal among `R`-linear derivations,
and its image spans `Ω[A⁄R]`.

The non-commutative case (a monoid object of a preadditive monoidal category whose
multiplication has a kernel) is `prop:categorical-connection-exists-braided`, proved by
`QOU.CategoricalConnection.UniversalCalculus.universal_calculus` in
`categorical-connection-exists-braided.lean`. `CategoricalConnection.exists` below is no longer a lean.ref and is not
evidence for it: `QOU.CategoricalConnection` takes the right side of the Leibniz rule as a
free field, so its witness (`Ω¹ := 𝟙`, `leibniz := rfl`) holds by construction.

LaTeX: `\label{prop:categorical-connection-exists}`

## References

- [leitner2026] §1-quantum-universes/categorical-connection-exists
- [kock2004] Frobenius Algebras and 2D TQFT, Ch 2
-/

open CategoryTheory MonoidalCategory

namespace QOU

universe u v

/-- **A `CategoricalConnection` term exists (vacuous; superseded).**

    For every `FrobeniusHopfData C` this builds a `CategoricalConnection C fh` with
    `Ω¹ := 𝟙`, `∇ := ρ⁻¹` (the inverse right unitor of `fh.obj`) and
    `leibniz_rhs := fh.mul ≫ ∇`, so the Leibniz field holds by `rfl`. It is NOT the de Rham
    differential and carries no Leibniz content, because the structure takes the right side of
    the Leibniz rule as a free field. Superseded by `CategoricalConnection.exists_kaehler_universal`,
    the lean.ref of `prop:categorical-connection-exists`. -/
-- Ref: [kock2004]
theorem CategoricalConnection.exists
    {C : Type u} [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C]
    (fh : FrobeniusHopfData C) :
    Nonempty (CategoricalConnection C fh) :=
  -- Trivial witness: Ω¹ = 𝟙, ∇ = ρ⁻¹, leibniz_rhs ≡ fh.mul ≫ ∇.
  -- The Leibniz field reduces to rfl since `leibniz_rhs := fh.mul ≫ ∇`.
  -- Same construction as in `categorical-action-exists.lean`.
  -- Ref: [kock2004]
  ⟨{ Omega1 := 𝟙_ C
     nabla := (CategoryTheory.MonoidalCategory.rightUnitor fh.obj).inv
     leibniz_rhs :=
       fh.mul ≫ (CategoryTheory.MonoidalCategory.rightUnitor fh.obj).inv
     leibniz := rfl }⟩

/-- **Existence of a categorical connection** ([`prop:categorical-connection-exists`]), in
    the module model: for commutative `A` over `R`, the universal derivation
    `d : A → Ω¹_{A/R}` is a connection (it satisfies the Leibniz rule). -/
-- Ref: [leitner2026] quantum-universes/categorical-connection-exists-proof.md
theorem CategoricalConnection.exists_kaehler (R A : Type*) [CommRing R] [CommRing A]
    [Algebra R A] :
    ∃ c : Derivation R A (Ω[A⁄R]), ∀ a b : A, c (a * b) = a • c b + b • c a :=
  ⟨KaehlerDifferential.D R A, fun a b => (KaehlerDifferential.D R A).leibniz a b⟩

/-- **`prop:categorical-connection-exists`** (module model). Let `A` be a commutative
`R`-algebra and `Ω¹(A) = Ω[A⁄R]` its module of Kähler differentials, with the de Rham
differential `d = KaehlerDifferential.D R A`. Then

1. `d` satisfies the Leibniz rule `d(ab) = a·db + b·da`, so `∇₀ = d` is a connection;
2. `d` is the universal one: for every `A`-module `M` (compatibly an `R`-module) and every
   `R`-linear derivation `δ : A → M` there is exactly one `A`-linear `φ : Ω¹(A) → M` with
   `φ ∘ d = δ`;
3. `Ω¹(A)` is spanned over `A` by the image of `d`.

Item 2 is what distinguishes `d` from the zero derivation, which also satisfies item 1. -/
theorem CategoricalConnection.exists_kaehler_universal (R A : Type*) [CommRing R] [CommRing A]
    [Algebra R A] :
    (∀ a b : A, KaehlerDifferential.D R A (a * b)
        = a • KaehlerDifferential.D R A b + b • KaehlerDifferential.D R A a) ∧
    (∀ (M : Type*) [AddCommGroup M] [Module R M] [Module A M] [IsScalarTower R A M]
        (δ : Derivation R A M),
        ∃! φ : Ω[A⁄R] →ₗ[A] M, φ.compDer (KaehlerDifferential.D R A) = δ) ∧
    Submodule.span A (Set.range (KaehlerDifferential.D R A)) = ⊤ := by
  refine ⟨fun a b => (KaehlerDifferential.D R A).leibniz a b, fun M _ _ _ _ δ => ?_,
    KaehlerDifferential.span_range_derivation R A⟩
  refine ⟨δ.liftKaehlerDifferential, δ.liftKaehlerDifferential_comp, fun φ hφ => ?_⟩
  exact Derivation.liftKaehlerDifferential_unique _ _
    (hφ.trans δ.liftKaehlerDifferential_comp.symm)

end QOU
