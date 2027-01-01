/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartSystem.DisjointDComplE

/-!
# The segments seen in one chart: `continuousOn_Ioo`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartSystem`.

Archimedean step: T3 `continuousOn_Ioo`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

variable (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι]

include hfin

section Classify

variable [T2Space X] (m : ι)

/-- A segment is in the disc `m` when its midpoint is. -/
def In (σ : S d hfin) : Prop := π d hfin σ (1 / 2) ∈ (d m).D

theorem continuousOn_Ioo (σ : S d hfin) : ContinuousOn (π d hfin σ) (Ioo 0 1) :=
  (cont d hfin σ).mono Ioo_subset_Icc_self

end Classify

end Segs

end MathlibExt.Rado
