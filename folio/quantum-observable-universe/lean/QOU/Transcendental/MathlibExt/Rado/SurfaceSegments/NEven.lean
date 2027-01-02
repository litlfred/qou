/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.SixLe

/-!
# The segments of a family of chart circles: `n_even`

One step of `QOU.Transcendental.MathlibExt.Rado.SurfaceSegments`.

Archimedean step: T3 `n_even`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

section Data

variable [Finite ι] (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite)

include hfin

theorem n_even (i : ι) : n d hfin i % 2 = 0 := (exists_T d hfin i).choose_spec.choose_spec.2.1

end Data

end Segs

end MathlibExt.Rado
