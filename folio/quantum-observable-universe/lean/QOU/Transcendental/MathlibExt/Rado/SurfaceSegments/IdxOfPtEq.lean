/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.Meet
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.TurnMemTarget

/-!
# The segments of a family of chart circles: `idx_of_pt_eq`

One step of `QOU.Transcendental.MathlibExt.Rado.SurfaceSegments`.

Archimedean step: T3 `idx_of_pt_eq`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

section Data

variable [Finite ι] (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite)

include hfin

/-- Two marks of one circle give the same point only when they are equal or the two ends. -/
theorem idx_of_pt_eq (i : ι) {a b : ℕ} (ha : a ≤ n d hfin i) (hb : b ≤ n d hfin i)
    (h : pt d i (T d hfin i a) = pt d i (T d hfin i b)) :
    a = b ∨ (a = 0 ∧ b = n d hfin i) ∨ (a = n d hfin i ∧ b = 0) := by
  have hT := T_lt d hfin i
  have hn := T_n d hfin i
  obtain ⟨m, hm⟩ := (pt_eq_iff d i).1 h
  have r : ∀ c ≤ n d hfin i, T d hfin i 0 ≤ T d hfin i c ∧ T d hfin i c ≤ T d hfin i 0 + 1 :=
    fun c hc => ⟨le_of_mono hT (Nat.zero_le c) hc, hn ▸ le_of_mono hT hc le_rfl⟩
  obtain ⟨c, hc, hc', he⟩ := eq_T_of_congr hT hn (r a ha) hb hm
  have e1 := eq_of_T_eq hT ha hc he
  obtain ⟨c', hc2, hc2', he'⟩ := eq_T_of_congr hT hn (r b hb) ha (m := -m) (by push_cast; linarith)
  have e2 := eq_of_T_eq hT hb hc2 he'
  omega

end Data

end Segs

end MathlibExt.Rado
