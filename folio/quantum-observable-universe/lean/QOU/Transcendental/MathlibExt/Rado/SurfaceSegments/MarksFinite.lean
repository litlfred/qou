/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.CrossFinite

/-!
# The segments of a family of chart circles: `marks_finite`

One step of `QOU.Transcendental.MathlibExt.Rado.SurfaceSegments`.

Archimedean step: T3 `marks_finite`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

/-- The marked turns of circle `i`: its crossings and three more. -/
def marks (i : ι) : Set ℝ := cross d i ∪ {0, 1 / 3, 2 / 3}

theorem marks_finite [Finite ι] (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) (i : ι) :
    (marks d i).Finite :=
  (cross_finite d hfin i).union (Set.toFinite _)

end Segs

end MathlibExt.Rado
