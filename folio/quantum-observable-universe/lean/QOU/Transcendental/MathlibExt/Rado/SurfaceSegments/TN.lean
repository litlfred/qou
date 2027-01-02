/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.TLt

/-!
# The segments of a family of chart circles: `T_n`

One step of `QOU.Transcendental.MathlibExt.Rado.SurfaceSegments`.

Archimedean step: T3 `T_n`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

section Data

variable [Finite ι] (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite)

include hfin

theorem T_n (i : ι) : T d hfin i (n d hfin i) = T d hfin i 0 + 1 :=
  (exists_T d hfin i).choose_spec.choose_spec.2.2.2.1

end Data

end Segs

end MathlibExt.Rado
