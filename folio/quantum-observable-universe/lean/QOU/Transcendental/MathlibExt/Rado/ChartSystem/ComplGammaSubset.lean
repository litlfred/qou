/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartSystem.PhiImageGamma

/-!
# The segments seen in one chart: `compl_γ_subset`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartSystem`.

Archimedean step: T3 `compl_γ_subset`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

theorem compl_γ_subset (m : ι) : (d m).γᶜ ⊆ (d m).D ∪ (d m).Eᶜ := by
  intro x hx
  by_cases h : x ∈ (d m).D
  · exact Or.inl h
  · right
    rw [(d m).E_eq_D_union_γ]
    rintro (h' | h') <;> contradiction

end Segs

end MathlibExt.Rado
