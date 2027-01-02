import QOU.Transcendental.MathlibExt.RealizationAttach

/-!
# TopologicalHorn: `continuous_hornDist`

* `hornDist`: the distance of a point to the faces other than the face `k`.
* `continuous_hornDist`

Archimedean step: T3 `continuous_hornDist`
-/

open CategoryTheory Opposite Simplicial NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} (k : Fin (n + 2))

/-- The distance of a point to the faces other than the face `k`. -/
noncomputable def hornDist (z : simplex.{u} (n + 1)) : ℝ≥0 :=
  Finset.univ.inf' Finset.univ_nonempty fun i : Fin (n + 1) =>
    ⟨z.down.1 (k.succAbove i), z.down.2 _⟩

theorem continuous_hornDist : Continuous (hornDist.{u} k) :=
  Continuous.finset_inf'_apply _ fun _ _ => (continuous_coord _).subtype_mk _

end TopCat
