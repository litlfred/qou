/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.TN

/-!
# The segments of a family of chart circles: `T_marks`

One step of `QOU.Transcendental.MathlibExt.Rado.SurfaceSegments`.

Archimedean step: T3 `T_marks`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

section Data

variable [Finite ι] (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite)

include hfin

theorem T_marks (i : ι) : ∀ u ∈ marks d i, ∃ a ≤ n d hfin i, a % 2 = 0 ∧ T d hfin i a = u :=
  (exists_T d hfin i).choose_spec.choose_spec.2.2.2.2

end Data

end Segs

end MathlibExt.Rado
