/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.PtMemGamma
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.TurnMemTarget

/-!
# The segments of a family of chart circles: `continuous_pt`

One step of `QOU.Transcendental.MathlibExt.Rado.SurfaceSegments`.

Archimedean step: T3 `continuous_pt`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

theorem continuous_pt (i : ι) : Continuous (pt d i) := by
  refine continuous_iff_continuousAt.2 fun u => ?_
  exact ((d i).φ.continuousAt_symm (turn_mem_target d i u)).comp
    (continuous_turn _ _).continuousAt

end Segs

end MathlibExt.Rado
