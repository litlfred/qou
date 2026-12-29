/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChartSystem.PhiMemSphere

/-!
# The segments seen in one chart: `φ_image_γ`

One step of `QOU.Transcendental.MathlibExt.Rado.ChartSystem`.

Archimedean step: T3 `φ_image_γ`
-/

namespace MathlibExt.Rado

open Set Metric Complex Arcs Schoenflies

namespace Segs

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*} (d : ι → ChartDisc X)

theorem φ_image_γ (m : ι) : (d m).φ '' (d m).γ = sphere (d m).c (d m).ρ := by
  apply Subset.antisymm
  · rintro _ ⟨x, hx, rfl⟩
    exact φ_mem_sphere d hx
  · intro z hz
    exact ⟨_, ⟨z, hz, rfl⟩, (d m).φ.right_inv ((d m).sphere_subset_target hz)⟩

end Segs

end MathlibExt.Rado
