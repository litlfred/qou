import QOU.Transcendental.MathlibExt.RealizationComparison.QuasiIsoCompare

/-!
# RealizationComparison: `quasiIso_toTop`

* `quasiIso_toTop`: the realization of a map that is an isomorphism on homology is an isomorphism
  on homology.
-/

open CategoryTheory Opposite Simplicial Topology ChainComplex

universe u

namespace SSet

variable {k : Type u} [Ring k] {K : SSet.{u}} {m n : ℕ}

/-- The realization of a map that is an isomorphism on homology is an isomorphism on homology. -/
theorem quasiIso_toTop {k : Type u} [Ring k] {K L : SSet.{u}} (f : K ⟶ L)
    (hf : QuasiIso ((chains k).map f)) : QuasiIso ((TopCat.chains k).map (toTop.map f)) := by
  have a := quasiIso_compare k K
  have b := quasiIso_compare k L
  have c : QuasiIso (compare k K ≫ (TopCat.chains k).map (toTop.map f)) := by
    rw [← compare_naturality]; infer_instance
  exact quasiIso_of_comp_left (compare k K) _ (hφφ' := c)

end SSet
