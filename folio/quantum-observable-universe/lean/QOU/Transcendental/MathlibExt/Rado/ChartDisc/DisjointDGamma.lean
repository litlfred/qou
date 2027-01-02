/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartDisc.EEqDUnionGamma

/-!
# Chart discs on a surface modelled on `ℂ`: `disjoint_D_γ`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartDisc`.

Archimedean step: T3 `disjoint_D_γ`
-/

namespace MathlibExt.Rado

open Set Metric Topology

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X]

namespace ChartDisc

variable {X} (d : ChartDisc X)

theorem disjoint_D_γ : Disjoint d.D d.γ := by
  rw [D, γ, chartCircle]
  refine disjoint_left.2 ?_
  rintro _ ⟨z, hz, rfl⟩ ⟨w, hw, hwz⟩
  have := d.φ.symm.injOn (d.sphere_subset_target hw) (d.ball_subset_target hz) hwz
  subst this
  exact (ne_of_lt (mem_ball.1 hz)) (mem_sphere.1 hw)

end ChartDisc

end MathlibExt.Rado
