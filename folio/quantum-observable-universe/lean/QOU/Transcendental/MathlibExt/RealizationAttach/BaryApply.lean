import QOU.Transcendental.MathlibExt.RealizationTopology
import MathlibExt.SimplicialAttach
import QOU.Transcendental.MathlibExt.ExcisionGluing

/-!
# RealizationAttach: `bary_apply`

* `bary`: the centre of the simplex.
* `bary_apply`

Archimedean step: T3 `bary_apply`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

/-- The centre of the simplex. -/
noncomputable def bary (m : ℕ) : simplex.{u} m := centre m m (vertices m)

theorem bary_apply (i : Fin (m + 1)) : (bary.{u} m).down.1 i = ((m : ℝ) + 1)⁻¹ := by
  rw [bary, centre, comb_vertices, ofCoords_apply]

end SSet
