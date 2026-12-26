import QOU.MathlibExt.RealizationFinite.ContractibleSpaceToTopStdSimplex

/-!
# RealizationFinite: `_root_.ContractibleSpace.homotopic`

* `_root_.ContractibleSpace.homotopic`: any two maps to a contractible space are homotopic.

Archimedean step: T3 `_root_.ContractibleSpace.homotopic`
-/

open CategoryTheory Opposite Simplicial Topology ChainComplex MonoidalCategory

universe u

namespace SSet

variable {k : Type u} [Ring k] {K : SSet.{u}} {m n : ℕ}

/-- Any two maps to a contractible space are homotopic. -/
theorem _root_.ContractibleSpace.homotopic {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [ContractibleSpace Y] (f g : C(X, Y)) : ContinuousMap.Homotopic f g := by
  obtain ⟨a, ha⟩ := id_nullhomotopic Y
  have h (f : C(X, Y)) : f.Homotopic (ContinuousMap.const X a) :=
    ha.comp (ContinuousMap.Homotopic.refl f)
  exact (h f).trans (h g).symm

end SSet
