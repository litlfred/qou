/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.PtEqIff
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.TurnMemTarget

/-!
# The segments of a family of chart circles: `exists_pt`

One step of `QOU.Transcendental.MathlibExt.Rado.SurfaceSegments`.

Archimedean step: T3 `exists_pt`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

theorem exists_pt (i : ι) {x : X} (hx : x ∈ (d i).γ) : ∃ u ∈ Ico (0 : ℝ) 1, pt d i u = x := by
  obtain ⟨z, hz, rfl⟩ := hx
  obtain ⟨u, hu, rfl⟩ := exists_turn (d i).c (d i).ρ 0 hz
  exact ⟨u, by simpa using hu, rfl⟩

end Segs

end MathlibExt.Rado
