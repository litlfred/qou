/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartSystem.OutIoo

/-!
# The segments seen in one chart: `Icc_subset_closure`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartSystem`.

Archimedean step: T3 `Icc_subset_closure`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

variable (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι]

include hfin

section Classify

variable [T2Space X] (m : ι)

theorem Icc_subset_closure (σ : S d hfin) :
    π d hfin σ '' Icc 0 1 ⊆ closure (π d hfin σ '' Ioo 0 1) := by
  rw [← closure_Ioo (zero_ne_one' ℝ)]
  exact ContinuousOn.image_closure (by rw [closure_Ioo (zero_ne_one' ℝ)]; exact cont d hfin σ)

end Classify

end Segs

end MathlibExt.Rado
