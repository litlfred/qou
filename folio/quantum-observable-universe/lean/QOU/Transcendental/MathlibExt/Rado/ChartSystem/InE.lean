/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartSystem.IccSubsetClosure

/-!
# The segments seen in one chart: `in_E`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartSystem`.

Archimedean step: T3 `in_E`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

variable (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι]

include hfin

section Classify

variable [T2Space X] (m : ι)

/-- An in segment lies in the closed disc. -/
theorem in_E {σ : S d hfin} (hσ : σ.1 ≠ m) (h : In d hfin m σ) :
    π d hfin σ '' Icc 0 1 ⊆ (d m).E :=
  (Icc_subset_closure d hfin σ).trans
    ((closure_mono ((in_Ioo d hfin m hσ h).trans (d m).D_subset_E)).trans
      (d m).isClosed_E.closure_subset)

end Classify

end Segs

end MathlibExt.Rado
