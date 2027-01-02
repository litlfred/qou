/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.NEven

/-!
# The segments of a family of chart circles: `T_lt`

One step of `QOU.Transcendental.MathlibExt.Rado.SurfaceSegments`.

Archimedean step: T3 `T_lt`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

section Data

variable [Finite ι] (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite)

include hfin

theorem T_lt (i : ι) : ∀ k < n d hfin i, T d hfin i k < T d hfin i (k + 1) :=
  (exists_T d hfin i).choose_spec.choose_spec.2.2.1

end Data

end Segs

end MathlibExt.Rado
