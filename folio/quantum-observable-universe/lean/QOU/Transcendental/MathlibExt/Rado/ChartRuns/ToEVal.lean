/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartRuns.ExistsToE

/-!
# The runs of a circle through a disc: `toE_val`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartRuns`.

Archimedean step: T3 `toE_val`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

variable (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι]

include hfin

variable [T2Space X] (m : ι)

/-- A segment as an edge of the chart system at `m` (a fixed default when it does not lie in the
closed disc). -/
noncomputable def toE (σ : S d hfin) : Em d hfin m := (exists_toE d hfin m σ).choose

theorem toE_val {σ : S d hfin} (h : π d hfin σ '' Icc 0 1 ⊆ (d m).E) :
    (toE d hfin m σ).1 = σ :=
  (exists_toE d hfin m σ).choose_spec h

end Segs

end MathlibExt.Rado
