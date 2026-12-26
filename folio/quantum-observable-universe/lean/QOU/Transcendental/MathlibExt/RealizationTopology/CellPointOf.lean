import QOU.MathlibExt.RealizationTopology.IsClosedEmbeddingToTopMap

/-!
# RealizationTopology: `cell_pointOf`

* `cell`: the cell of a point: the nondegenerate simplex with the point in its interior.
* `cell_pointOf`

Archimedean step: T3 `cell_pointOf`
-/

open CategoryTheory Opposite Simplicial Topology

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}} {n m l : ℕ}

/-- The cell of a point: the nondegenerate simplex with the point in its interior. -/
noncomputable def cell (p : toTop.obj K) : Σ m : ℕ, K _⦋m⦌ :=
  ⟨(normalForm p).down.1, (normalForm p).down.2.1⟩

theorem cell_pointOf {y : K _⦋m⦌} {s : simplex.{u} m} (hy : y ∈ K.nonDegenerate m)
    (hs : Interior s) : cell (pointOf y s) = ⟨m, y⟩ := by
  rw [cell, normalForm_pointOf (isNormalForm_self hy hs)]

end SSet
