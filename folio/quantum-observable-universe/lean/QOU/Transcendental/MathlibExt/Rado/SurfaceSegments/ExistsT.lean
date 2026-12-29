/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.MarksFinite

/-!
# The segments of a family of chart circles: `exists_T`

One step of `QOU.Transcendental.MathlibExt.Rado.SurfaceSegments`.

Archimedean step: T3 `exists_T`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

section Data

variable [Finite ι] (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite)

include hfin

theorem exists_T (i : ι) :
    ∃ (T : ℕ → ℝ) (n : ℕ), 6 ≤ n ∧ n % 2 = 0 ∧ (∀ k < n, T k < T (k + 1)) ∧
      T n = T 0 + 1 ∧ ∀ u ∈ marks d i, ∃ a ≤ n, a % 2 = 0 ∧ T a = u := by
  have hf := marks_finite d hfin i
  obtain ⟨T, n, h6, h2, hT, hn, hM⟩ := exists_marks hf.toFinset (by
    intro u hu
    rw [Set.Finite.mem_toFinset] at hu
    rcases hu with ⟨hu, -⟩ | hu
    · exact hu
    · simp only [mem_insert_iff, mem_singleton_iff] at hu
      rcases hu with rfl | rfl | rfl <;> norm_num) (by
    have : ({0, 1 / 3, 2 / 3} : Finset ℝ) ⊆ hf.toFinset := by
      intro u hu
      rw [Set.Finite.mem_toFinset]
      simp only [Finset.mem_insert, Finset.mem_singleton] at hu
      right
      rcases hu with rfl | rfl | rfl <;> simp
    have h3 : ({0, 1 / 3, 2 / 3} : Finset ℝ).card = 3 := by
      rw [Finset.card_insert_of_notMem (by norm_num), Finset.card_pair (by norm_num)]
    exact h3 ▸ Finset.card_le_card this)
  exact ⟨T, n, h6, h2, hT, hn, fun u hu => hM u (by simpa using hu)⟩

end Data

end Segs

end MathlibExt.Rado
