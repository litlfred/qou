import QOU.Core.QDifferentialGeometry
import Mathlib.CategoryTheory.Linear.Basic


/-!
# QOU.CategoricalLagrangian.exists — existence of the categorical Lagrangian

`𝓛_q(∇, ψ) = 𝒟_∇² + ψ* ⊗ 𝒟_∇ψ` exists as an endomorphism of `A`, built by
composition and addition in the `R`-linear monoidal category `C` from a
Dirac operator and a state; the costate is the adjoint section
`ψ* = ∫_A ∘ μ ∘ ((S ∘ ψ) ⊗ id_A) ∘ ℓ_A⁻¹` of the state.  The witness genuinely realises the
defining formula — `lagrangian` **equals** `𝒟² + ψ*⊗𝒟ψ`, not a trivial
identity.

LaTeX: `\label{prop:categorical-lagrangian-exists}`

## References

- [leitner2026] §2-quantum-observable-universes/categorical-lagrangian-exists
- [connes1994] Noncommutative Geometry
-/

open scoped CategoryTheory CategoryTheory.MonoidalCategory

namespace QOU

universe u v

/-- **Existence of the categorical Lagrangian.**

    In an `R`-linear monoidal category `C`, for any Dirac operator `D` and
    state `ψ`, with `ψ*` the adjoint section of `ψ`, there exists a `CategoricalLagrangian R C fh` whose
    `lagrangian` endomorphism is exactly `𝒟_∇² + ψ* ⊗ 𝒟_∇ψ`.

    This replaces the earlier `Nonempty (CategoricalLagrangian C fh)` proved
    by a trivial identity witness: the existential now pins the `lagrangian`
    field to the defining formula of [`def:categorical-lagrangian`]. -/
-- Ref: [connes1994]
theorem CategoricalLagrangian.exists
    {R : Type*} [CommRing R]
    {C : Type u} [CategoryTheory.Category.{v} C]
    [CategoryTheory.MonoidalCategory C] [CategoryTheory.BraidedCategory C]
    [CategoryTheory.Preadditive C] [CategoryTheory.Linear R C]
    (fh : FrobeniusHopfData C)
    (dirac : CategoricalDiracOperator R C fh)
    (state : (𝟙_ C) ⟶ fh.obj) :
    ∃ L : CategoricalLagrangian R C fh,
      L.state = state ∧
      L.lagrangian = dirac.dirac ≫ dirac.dirac +
        adjointSection fh state ≫ state ≫ dirac.dirac :=
  ⟨{ dirac := dirac
     state := state
     costate := adjointSection fh state
     costate_formula := rfl
     lagrangian := dirac.dirac ≫ dirac.dirac +
        adjointSection fh state ≫ state ≫ dirac.dirac
     lagrangian_formula := rfl }, rfl, rfl⟩

end QOU
