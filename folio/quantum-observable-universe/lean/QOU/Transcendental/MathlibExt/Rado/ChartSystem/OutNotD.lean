/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartSystem.InE

/-!
# The segments seen in one chart: `out_not_D`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartSystem`.

Archimedean step: T3 `out_not_D`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

variable (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι]

include hfin

section Classify

variable [T2Space X] (m : ι)

/-- An out segment misses the open disc. -/
theorem out_not_D {σ : S d hfin} (hσ : σ.1 ≠ m) (h : ¬ In d hfin m σ) {s : ℝ}
    (hs : s ∈ Icc (0 : ℝ) 1) : π d hfin σ s ∉ (d m).D := by
  have h1 : π d hfin σ s ∈ closure (d m).Eᶜ :=
    closure_mono (out_Ioo d hfin m hσ h) (Icc_subset_closure d hfin σ ⟨s, hs, rfl⟩)
  have h2 : Disjoint (closure (d m).Eᶜ) (d m).D :=
    (disjoint_D_compl_E d m).symm.closure_left (d m).isOpen_D
  exact fun h3 => h2.ne_of_mem h1 h3 rfl

end Classify

end Segs

end MathlibExt.Rado
