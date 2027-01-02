import QOU.Transcendental.MathlibExt.SingularLoops.CoordOneDim

/-!
# SingularLoops: `coordI_segPoint`

* `segPoint`: the point of the segment with given first coordinate.
* `coordI_segPoint`

Archimedean step: T3 `coordI_segPoint`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} {Z : TopCat.{u}} {z : Z}

/-- The point of the segment with given first coordinate. -/
noncomputable def segPoint (s : I) : simplex.{u} 1 :=
  ofCoords (![(s : ℝ), 1 - s] : Fin 2 → ℝ)
    (Fin.forall_fin_two.mpr ⟨s.2.1, sub_nonneg.mpr s.2.2⟩) <|
    (Fin.sum_univ_two _).trans (add_sub_cancel (s : ℝ) 1)

theorem coordI_segPoint (s : I) : coordI 0 (segPoint.{u} s) = s := rfl

end TopCat
