/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartSystem
import MathlibExt.Rado.RunsNat
import MathlibExt.Rado.Residues

/-!
# The runs of a circle through a disc: `mem_D_of`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartRuns`.

Archimedean step: T3 `mem_D_of`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

theorem mem_D_of {m : ι} {x : X} (hE : x ∈ (d m).E) (hγ : x ∉ (d m).γ) : x ∈ (d m).D := by
  rw [(d m).E_eq_D_union_γ] at hE
  exact hE.resolve_right hγ

end Segs

end MathlibExt.Rado
