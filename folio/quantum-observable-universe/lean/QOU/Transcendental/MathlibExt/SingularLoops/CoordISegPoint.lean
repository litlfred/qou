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
def segPoint (s : I) : simplex.{u} 1 := ⟨⟨![⟨s, s.2.1⟩, ⟨1 - s, sub_nonneg.mpr s.2.2⟩], by
  change ∑ i : Fin 2, _ = _
  rw [Fin.sum_univ_two]
  exact Subtype.ext (add_sub_cancel (s : ℝ) 1)⟩⟩

theorem coordI_segPoint (s : I) : coordI 0 (segPoint.{u} s) = s := rfl

end TopCat
