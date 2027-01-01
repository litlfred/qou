/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartSystem.IooAvoid

/-!
# The segments seen in one chart: `in_Ioo`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartSystem`.

Archimedean step: T3 `in_Ioo`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

variable (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι]

include hfin

section Classify

variable [T2Space X] (m : ι)

theorem in_Ioo {σ : S d hfin} (hσ : σ.1 ≠ m) (h : In d hfin m σ) :
    π d hfin σ '' Ioo 0 1 ⊆ (d m).D :=
  (isPreconnected_Ioo.image _ (continuousOn_Ioo d hfin σ)).subset_left_of_subset_union
    (d m).isOpen_D (d m).isClosed_E.isOpen_compl (disjoint_D_compl_E d m)
    ((Ioo_avoid d hfin m hσ).trans (compl_γ_subset d m))
    ⟨_, ⟨1 / 2, ⟨by norm_num, by norm_num⟩, rfl⟩, h⟩

end Classify

end Segs

end MathlibExt.Rado
