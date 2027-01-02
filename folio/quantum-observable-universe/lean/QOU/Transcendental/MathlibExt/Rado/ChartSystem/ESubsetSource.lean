/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments
import QOU.Transcendental.MathlibExt.Rado.ChainVertices
import QOU.Transcendental.MathlibExt.Rado.JordanFan

/-!
# The segments seen in one chart: `E_subset_source`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartSystem`.

Archimedean step: T3 `E_subset_source`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

theorem E_subset_source (m : ι) : (d m).E ⊆ (d m).φ.source := by
  rintro _ ⟨z, hz, rfl⟩
  exact (d m).φ.map_target ((d m).closedBall_subset_target hz)

end Segs

end MathlibExt.Rado
