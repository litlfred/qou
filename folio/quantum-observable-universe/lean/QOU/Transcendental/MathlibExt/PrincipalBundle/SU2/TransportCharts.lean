import Mathlib.Geometry.Manifold.IsManifold.Basic

/-!
# The smooth structure carried by a homeomorphism

Archimedean step: T3 Homeomorph.transport_isManifold
-/

set_option autoImplicit false

open Set Topology Filter Manifold Metric
open scoped ContDiff

namespace Homeomorph

variable {E H X Y : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace H]
  [TopologicalSpace X] [TopologicalSpace Y] [ChartedSpace H Y] (h : X ≃ₜ Y)

/-- The charts of `Y`, read on `X` through a homeomorphism `X ≃ₜ Y`. -/
abbrev transportCharts : ChartedSpace H X where
  atlas := (fun e => h.toOpenPartialHomeomorph ≫ₕ e) '' atlas H Y
  chartAt x := h.toOpenPartialHomeomorph ≫ₕ chartAt H (h x)
  mem_chart_source x := by simp
  chart_mem_atlas x := mem_image_of_mem _ (chart_mem_atlas H (h x))

variable (I : ModelWithCorners ℝ E H) (n : WithTop ℕ∞)

theorem transport_isManifold [IsManifold I n Y] :
    letI := h.transportCharts (H := H)
    IsManifold I n X := by
  letI := h.transportCharts (H := H)
  refine { compatible := ?_ }
  rintro _ _ ⟨e, he, rfl⟩ ⟨e', he', rfl⟩
  refine (contDiffGroupoid n I).mem_of_eqOnSource (HasGroupoid.compatible he he') ?_
  refine ⟨?_, fun x _ => ?_⟩
  · ext x; simp
  · simp

end Homeomorph
