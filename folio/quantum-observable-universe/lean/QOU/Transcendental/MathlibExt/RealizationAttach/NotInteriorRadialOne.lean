import QOU.Transcendental.MathlibExt.RealizationAttach.RadialBoundary

/-!
# RealizationAttach: `not_interior_radial_one`

* `not_interior_radial_one`

Archimedean step: T3 `not_interior_radial_one`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

theorem not_interior_radial_one (t : {t : simplex.{u} m // t ≠ bary m}) :
    ¬Interior (radial 1 t) := by
  obtain ⟨i, hi⟩ := exists_minCoord t.1
  refine fun h => h i ((radial_apply 1 t i).trans ?_)
  rw [hi, show σ 1 = 0 by simp, show toNNReal 0 = 0 from rfl, tsub_self]
  simp

end SSet
