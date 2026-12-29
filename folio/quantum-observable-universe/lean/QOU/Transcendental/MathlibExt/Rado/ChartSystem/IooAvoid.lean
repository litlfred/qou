/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartSystem.ContinuousOnIoo

/-!
# The segments seen in one chart: `Ioo_avoid`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartSystem`.

Archimedean step: T3 `Ioo_avoid`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

variable (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite) [Finite ι]

include hfin

section Classify

variable [T2Space X] (m : ι)

theorem Ioo_avoid {σ : S d hfin} (hσ : σ.1 ≠ m) : π d hfin σ '' Ioo 0 1 ⊆ (d m).γᶜ := by
  rintro _ ⟨s, hs, rfl⟩ h
  rcases ends_of_cross d hfin σ (Ioo_subset_Icc_self hs) (Ne.symm hσ) h with h | h
  · exact hs.1.ne' h
  · exact hs.2.ne h

end Classify

end Segs

end MathlibExt.Rado
