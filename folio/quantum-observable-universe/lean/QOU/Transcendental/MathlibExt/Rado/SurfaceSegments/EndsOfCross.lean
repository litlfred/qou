/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.InjOn

/-!
# The segments of a family of chart circles: `ends_of_cross`

One step of `QOU.Transcendental.MathlibExt.Rado.SurfaceSegments`.

Archimedean step: T3 `ends_of_cross`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

section Data

variable [Finite ι] (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite)

include hfin

/-- A point of a segment of circle `i` that lies on another circle is an end. -/
theorem ends_of_cross (σ : S d hfin) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) {j : ι} (hj : j ≠ σ.1)
    (h : π d hfin σ s ∈ (d j).γ) : s = 0 ∨ s = 1 := by
  obtain ⟨a, ha, -, m, hm⟩ := congr_of_cross d hfin σ.1 hj h
  exact ends_of_congr (T_lt d hfin σ.1) (T_n d hfin σ.1) σ.2.isLt hs ha hm

end Data

end Segs

end MathlibExt.Rado
