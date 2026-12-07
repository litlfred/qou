import Mathlib.CategoryTheory.Monoidal.Category
import Mathlib.CategoryTheory.Category.Basic
import Mathlib.CategoryTheory.Preadditive.Basic


/-!
# QOU.WeightDecomposition

The `T`-weight decomposition of differential forms `Ω^k(A)` into
weight-zero and non-zero-weight components.

Extracted from folio/quantum-observable-universe/lean/ for content-block co-location.
Source: folio/quantum-observable-universe/lean/QOU/QuantumObservableUniverse.lean (monolithic)
-/

open CategoryTheory MonoidalCategory

namespace QOU

universe u v

/-- **Weight decomposition** of differential forms.

    Given a torus action on `Ω^k(A)`, every form `α` decomposes uniquely
    as `α = α₀ + α_{≠0}` where `α₀ = wt₀(α)` is the weight-zero component
    and `α_{≠0} = wt_{≠0}(α)` the non-zero-weight component. The fields
    `proj_H` and `proj_V` carry `wt₀` and `wt_{≠0}`; they are distinct from
    the contact projections `π_H`, `π_V = θ_A ∧ ι_ξ` of `def:categorical-reeb`.

    The projections are idempotent and complementary:
    `wt₀ + wt_{≠0} = id`, `wt₀ ∘ wt₀ = wt₀`, `wt_{≠0} ∘ wt_{≠0} = wt_{≠0}`.

    LaTeX: `\label{def:weight-decomposition}`
    Ref: [lusztig1993] https://doi.org/10.1007/978-0-8176-4717-9 -/
structure WeightDecomposition (C : Type u) [Category.{v} C]
    [MonoidalCategory C] [Preadditive C] where
  /-- The object of `k`-forms `Ω^k(A)` in `C`. -/
  forms : C
  /-- The weight-zero projection `wt₀ : Ω^k(A) → Ω^k(A)`. -/
  proj_H : forms ⟶ forms
  /-- The non-zero-weight projection `wt_{≠0} : Ω^k(A) → Ω^k(A)`. -/
  proj_V : forms ⟶ forms
  /-- Complementarity: `wt₀ + wt_{≠0} = id`. -/
  complementary : proj_H + proj_V = 𝟙 forms
  /-- Idempotency of the weight-zero projection. -/
  proj_H_idem : proj_H ≫ proj_H = proj_H
  /-- Idempotency of the non-zero-weight projection. -/
  proj_V_idem : proj_V ≫ proj_V = proj_V

end QOU
