/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.ExistsT

/-!
# The segments of a family of chart circles: `six_le`

One step of `QOU.Transcendental.MathlibExt.Rado.SurfaceSegments`.

Archimedean step: T3 `six_le`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

section Data

variable [Finite ι] (hfin : ∀ i j, i ≠ j → ((d i).γ ∩ (d j).γ).Finite)

include hfin

/-- The marks of circle `i`. -/
noncomputable def T (i : ι) : ℕ → ℝ := (exists_T d hfin i).choose

/-- The number of segments of circle `i`. -/
noncomputable def n (i : ι) : ℕ := (exists_T d hfin i).choose_spec.choose

theorem six_le (i : ι) : 6 ≤ n d hfin i := (exists_T d hfin i).choose_spec.choose_spec.1

end Data

end Segs

end MathlibExt.Rado
