/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartSystem.ESubsetSource

/-!
# The segments seen in one chart: `φ_mem_closedBall`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartSystem`.

Archimedean step: T3 `φ_mem_closedBall`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

theorem φ_mem_closedBall {m : ι} {x : X} (hx : x ∈ (d m).E) : (d m).φ x ∈ closedBall (d m).c (d m).ρ := by
  obtain ⟨z, hz, rfl⟩ := hx
  rwa [(d m).φ.right_inv ((d m).closedBall_subset_target hz)]

end Segs

end MathlibExt.Rado
