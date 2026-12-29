import QOU.Transcendental.MathlibExt.SingularLoops.SegPointCoordI

/-!
# SingularLoops: `continuous_segPoint`

* `continuous_segPoint`

Archimedean step: T3 `continuous_segPoint`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} {Z : TopCat.{u}} {z : Z}

theorem continuous_segPoint : Continuous segPoint.{u} := by
  refine continuous_simplex_iff.mpr fun i => ?_
  fin_cases i
  · exact continuous_subtype_val
  · exact continuous_const.sub continuous_subtype_val

end TopCat
