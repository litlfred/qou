import QOU.Transcendental.MathlibExt.RealizationAttach.RadialZero

/-!
# RealizationAttach: `radial_boundary`

* `radial_boundary`

Archimedean step: T3 `radial_boundary`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

theorem radial_boundary (s : I) (t : {t : simplex.{u} m // t ≠ bary m}) (h : ¬Interior t.1) :
    radial s t = t.1 := by
  refine hom_ext_coord fun i => (radial_apply s t i).trans ?_
  have e : scale t.1 = 1 := by
    rw [scale, minCoord_eq_zero h]; simp only [tsub_zero]; exact sum_eq_one t.1
  rw [minCoord_eq_zero h, e, tsub_zero, inv_one, mul_one, ← add_mul]
  have : toNNReal (σ s) + toNNReal s = 1 := by ext; simp
  rw [this, one_mul]

end SSet
