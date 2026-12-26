import QOU.MathlibExt.PathFibration.SubsingletonKanPiPathSpace

/-!
# PathFibration: `boundary_endpoint_bijective`

* `boundary_endpoint_bijective`: the connecting homomorphism of the path fibration is bijective.

Archimedean step: T3 `boundary_endpoint_bijective`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} (Y : TopCat.{u}) (y : Y)

variable {Y y}

variable (Y y) in
/-- The connecting homomorphism of the path fibration is bijective. -/
theorem boundary_endpoint_bijective (n : ℕ) : Function.Bijective
    (KanPi.boundary (toSSet.map (endpoint Y y)) pathVertex n) := by
  constructor
  · rw [← MonoidHom.ker_eq_bot_iff, exact_boundary_left, eq_bot_iff]
    rintro _ ⟨a, rfl⟩
    rw [(subsingleton_kanPi_pathSpace (n + 1)).elim a 1, map_one]; exact one_mem _
  · rw [← MonoidHom.range_eq_top, ← exact_boundary_right, eq_top_iff]
    exact fun a _ => (subsingleton_kanPi_pathSpace n).elim _ _

end TopCat
