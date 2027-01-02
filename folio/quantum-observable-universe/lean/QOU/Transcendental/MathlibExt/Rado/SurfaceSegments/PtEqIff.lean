/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.ContinuousPt
import QOU.Transcendental.MathlibExt.Rado.SurfaceSegments.TurnMemTarget

/-!
# The segments of a family of chart circles: `pt_eq_iff`

One step of `QOU.Transcendental.MathlibExt.Rado.SurfaceSegments`.

Archimedean step: T3 `pt_eq_iff`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

theorem pt_eq_iff (i : ι) {u v : ℝ} : pt d i u = pt d i v ↔ ∃ m : ℤ, u = v + m := by
  rw [← turn_eq_iff (d i).ρ_pos.ne']
  exact (d i).φ.symm.injOn.eq_iff (turn_mem_target d i u) (turn_mem_target d i v)

end Segs

end MathlibExt.Rado
