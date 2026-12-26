import QOU.Transcendental.MathlibExt.RealizationComparison.QuasiIsoCompareClosure

/-!
# RealizationComparison: `_root_.Topology.IsInducing.lift_continuous`

* `_root_.Topology.IsInducing.lift_continuous`: a map that becomes continuous after an inducing
  map is continuous.

Archimedean step: T3 `_root_.Topology.IsInducing.lift_continuous`
-/

open CategoryTheory Opposite Simplicial Topology ChainComplex

universe u

namespace SSet

variable {k : Type u} [Ring k] {K : SSet.{u}} {m n : ℕ}

/-- A map that becomes continuous after an inducing map is continuous. -/
theorem _root_.Topology.IsInducing.lift_continuous {A B Z : Type*} [TopologicalSpace A]
    [TopologicalSpace B] [TopologicalSpace Z] {i : A → B} (hi : Topology.IsInducing i) (s : C(Z, B))
    {g : Z → A} (hg : ∀ t, i (g t) = s t) : Continuous g :=
  hi.continuous_iff.mpr (s.continuous.congr fun t => (hg t).symm)

end SSet
