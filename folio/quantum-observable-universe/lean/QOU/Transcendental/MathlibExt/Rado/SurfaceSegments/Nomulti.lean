/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.OddNotCross
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.TurnMemTarget

/-!
# The segments of a family of chart circles: `nomulti`

One step of `QOU.Transcendental.MathlibExt.Rado.SurfaceSegments`.

Archimedean step: T3 `nomulti`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

section Data

variable [Finite ι] (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite)

include hfin

theorem nomulti (σ σ' : S d hfin)
    (h : ({π d hfin σ 0, π d hfin σ 1} : Set X) = {π d hfin σ' 0, π d hfin σ' 1}) : σ = σ' := by
  obtain ⟨i, k⟩ := σ
  obtain ⟨j, k'⟩ := σ'
  have hk := k.isLt
  have hk' := k'.isLt
  simp only [π_zero, π_one] at h
  by_cases hij : i = j
  · subst hij
    have h6 := six_le d hfin i
    rcases Set.pair_eq_pair_iff.1 h with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · have e1 := idx_of_pt_eq d hfin i hk.le hk'.le h1
      have e2 := idx_of_pt_eq d hfin i (by omega) (by omega) h2
      have : (k : ℕ) = k' := by omega
      rw [Fin.ext this]
    · have e1 := idx_of_pt_eq d hfin i hk.le (by omega) h1
      have e2 := idx_of_pt_eq d hfin i (by omega) hk'.le h2
      omega
  · exfalso
    -- one end of the first segment has odd index, and it lies on the second circle
    have hmem : ∀ x ∈ ({pt d j (T d hfin j k'), pt d j (T d hfin j (k' + 1))} : Set X),
        x ∈ (d j).γ := by
      rintro x (rfl | rfl) <;> exact pt_mem_γ d _ _
    rcases Nat.mod_two_eq_zero_or_one k with h0 | h0
    · refine odd_not_cross d hfin i (a := k + 1) (by omega) (by omega) (Ne.symm hij) (hmem _ ?_)
      rw [← h]; simp
    · refine odd_not_cross d hfin i (a := k) hk.le h0 (Ne.symm hij) (hmem _ ?_)
      rw [← h]; simp

end Data

end Segs

end MathlibExt.Rado
