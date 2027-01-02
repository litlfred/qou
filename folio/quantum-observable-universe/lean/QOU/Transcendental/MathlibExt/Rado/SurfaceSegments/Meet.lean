/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.PiMemGamma

/-!
# The segments of a family of chart circles: `meet`

One step of `QOU.Transcendental.MathlibExt.Rado.SurfaceSegments`.

Archimedean step: T3 `meet`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

section Data

variable [Finite ι] (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite)

include hfin

theorem meet (σ σ' : S d hfin) (s s' : ℝ) (hs : s ∈ Icc (0 : ℝ) 1) (hs' : s' ∈ Icc (0 : ℝ) 1)
    (h : π d hfin σ s = π d hfin σ' s') :
    (σ = σ' ∧ s = s') ∨ ((s = 0 ∨ s = 1) ∧ (s' = 0 ∨ s' = 1)) := by
  obtain ⟨i, k⟩ := σ
  obtain ⟨j, k'⟩ := σ'
  by_cases hij : i = j
  · subst hij
    have h' := (d i).φ.symm.injOn (turn_mem_target d _ _) (turn_mem_target d _ _) h
    rcases seg_meet (T_lt d hfin i) (T_n d hfin i) (d i).ρ_pos k.isLt k'.isLt hs hs' h' with
      ⟨hk, rfl⟩ | h2
    · exact Or.inl ⟨by rw [Fin.ext hk], rfl⟩
    · exact Or.inr h2
  · have h1 : π d hfin ⟨i, k⟩ s ∈ (d j).γ := by rw [h]; exact π_mem_γ d hfin ⟨j, k'⟩ s'
    have h2 : π d hfin ⟨j, k'⟩ s' ∈ (d i).γ := by rw [← h]; exact π_mem_γ d hfin ⟨i, k⟩ s
    exact Or.inr ⟨ends_of_cross d hfin ⟨i, k⟩ hs (Ne.symm hij) h1,
      ends_of_cross d hfin ⟨j, k'⟩ hs' hij h2⟩

end Data

end Segs

end MathlibExt.Rado
