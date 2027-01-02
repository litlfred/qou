/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.IdxOfPtEq
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.TurnMemTarget

/-!
# The segments of a family of chart circles: `odd_not_cross`

One step of `QOU.Transcendental.MathlibExt.Rado.SurfaceSegments`.

Archimedean step: T3 `odd_not_cross`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

section Data

variable [Finite ι] (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite)

include hfin

/-- A mark with odd index lies on no other circle. -/
theorem odd_not_cross (i : ι) {a : ℕ} (ha : a ≤ n d hfin i) (ha2 : a % 2 = 1) {j : ι}
    (hj : j ≠ i) : pt d i (T d hfin i a) ∉ (d j).γ := by
  intro h
  obtain ⟨b, hb, hb2, m, hm⟩ := congr_of_cross d hfin i hj h
  exact odd_not_congr (T_lt d hfin i) (T_n d hfin i) (n_even d hfin i) ha hb ha2 hb2 m hm

end Data

end Segs

end MathlibExt.Rado
