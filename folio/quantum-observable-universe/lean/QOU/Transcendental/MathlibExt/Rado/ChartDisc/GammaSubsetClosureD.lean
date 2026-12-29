/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartDisc.ENonempty

/-!
# Chart discs on a surface modelled on `ℂ`: `γ_subset_closure_D`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartDisc`.

Archimedean step: T3 `γ_subset_closure_D`
-/

namespace MathlibExt.Rado

open Set Metric Topology

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X]

namespace ChartDisc

variable {X} (d : ChartDisc X)

/-- The circle lies in the closure of the open disc. -/
theorem γ_subset_closure_D : d.γ ⊆ closure d.D := by
  rintro _ ⟨z, hz, rfl⟩
  have hcont : ContinuousOn d.φ.symm (closure (ball d.c d.ρ)) := by
    rw [closure_ball _ d.ρ_pos.ne']
    exact d.φ.continuousOn_symm.mono d.closedBall_subset_target
  have hz' : z ∈ closure (ball d.c d.ρ) := by
    rw [closure_ball _ d.ρ_pos.ne']; exact sphere_subset_closedBall hz
  exact hcont.image_closure ⟨z, hz', rfl⟩

end ChartDisc

end MathlibExt.Rado
