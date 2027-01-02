/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartDisc
import QOU.Transcendental.MathlibExt.Rado.CircleSegments

/-!
# The segments of a family of chart circles: `turn_mem_target`

One step of `QOU.Transcendental.MathlibExt.Rado.SurfaceSegments`.

Archimedean step: T3 `turn_mem_target`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

/-- The point at turn `u` of circle `i`. -/
noncomputable def pt (i : ι) (u : ℝ) : X := (d i).φ.symm (turn (d i).c (d i).ρ u)

theorem turn_mem_target (i : ι) (u : ℝ) : turn (d i).c (d i).ρ u ∈ (d i).φ.target :=
  (d i).sphere_subset_target (turn_mem_sphere _ (d i).ρ_pos.le u)

end Segs

end MathlibExt.Rado
