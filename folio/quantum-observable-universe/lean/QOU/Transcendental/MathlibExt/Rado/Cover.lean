/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Cover.MemChartDiscSelf

/-!
# `MathlibExt.Rado.Cover` — a finite cover of a compact surface by chart discs

Bean `qou-0nr6`, issue #16026: Radó's theorem in Lean, step S1.

A compact space modelled on the plane is covered by finitely many open discs, each the preimage
under a chart of a round open disc whose closed double lies inside the chart's target. The double
leaves room to enlarge each disc later (step S2) without leaving the chart.

No axiom, no `sorry`.

The earlier results, one per module, are in `Cover/`.

Archimedean step: T3 `exists_finite_chartDisc_cover`
-/

namespace MathlibExt.Rado

open Set Metric

variable {X : Type*} [TopologicalSpace X] [ChartedSpace RPlane X]

/-- **S1.** A compact space modelled on the plane is covered by finitely many chart discs. -/
theorem exists_finite_chartDisc_cover [CompactSpace X] :
    ∃ s : Finset X, ⋃ x ∈ s, chartDisc x = univ :=
  CompactSpace.elim_nhds_subcover chartDisc fun x =>
    (isOpen_chartDisc x).mem_nhds (mem_chartDisc_self x)

end MathlibExt.Rado
