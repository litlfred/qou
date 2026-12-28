import QOU.Transcendental.MathlibExt.RealizationAttach.ContinuousRadial

/-!
# RealizationAttach: `radial_zero`

* `radial_zero`

Archimedean step: T3 `radial_zero`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

theorem radial_zero (t : {t : simplex.{u} m // t ≠ bary m}) : radial 0 t = t.1 := by
  refine hom_ext_coord fun i => (radial_apply 0 t i).trans ?_
  simp

end SSet
