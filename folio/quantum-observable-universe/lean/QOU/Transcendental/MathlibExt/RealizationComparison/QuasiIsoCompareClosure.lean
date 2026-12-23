import QOU.Transcendental.MathlibExt.RealizationFinite

/-!
# RealizationComparison: `quasiIso_compare_closure`

* `quasiIso_compare_closure`

Archimedean step: T3 `quasiIso_compare_closure`
-/

open CategoryTheory Opposite Simplicial Topology ChainComplex

universe u

namespace SSet

variable {k : Type u} [Ring k] {K : SSet.{u}} {m n : ℕ}

theorem quasiIso_compare_closure {T : Set (Σ n, K _⦋n⦌)} (hT : T.Finite) :
    QuasiIso (compare k (closure T : SSet.{u})) :=
  have := finite_closure hT
  quasiIso_compare_of_finite

end SSet
