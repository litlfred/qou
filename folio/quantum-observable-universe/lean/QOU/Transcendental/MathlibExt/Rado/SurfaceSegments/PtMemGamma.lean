/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.TurnMemTarget

/-!
# The segments of a family of chart circles: `pt_mem_γ`

One step of `QOU.Transcendental.MathlibExt.Rado.SurfaceSegments`.

Archimedean step: T3 `pt_mem_γ`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

theorem pt_mem_γ (i : ι) (u : ℝ) : pt d i u ∈ (d i).γ :=
  ⟨_, turn_mem_sphere _ (d i).ρ_pos.le u, rfl⟩

end Segs

end MathlibExt.Rado
