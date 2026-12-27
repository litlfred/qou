import Mathlib.Geometry.Manifold.ContMDiff.Atlas
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2.TransportCharts

/-!
# The inverse homeomorphism is smooth for the structure it carries

Archimedean step: T3 Homeomorph.transport_contMDiff_symm
-/

set_option autoImplicit false

open Set Topology Filter Manifold Metric
open scoped ContDiff

namespace Homeomorph

variable {E H X Y : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace H]
  [TopologicalSpace X] [TopologicalSpace Y] [ChartedSpace H Y] (h : X ≃ₜ Y)

variable (I : ModelWithCorners ℝ E H) (n : WithTop ℕ∞)

theorem transport_contMDiff_symm [IsManifold I n Y] :
    letI := h.transportCharts (H := H)
    ContMDiff I I n h.symm := by
  letI := h.transportCharts (H := H)
  haveI := h.transport_isManifold I n
  intro y
  obtain ⟨x, rfl⟩ := h.surjective y
  have h1 : ContMDiffAt I I n (chartAt H (h x)) (h x) := contMDiffAt_of_mem_maximalAtlas
    (IsManifold.chart_mem_maximalAtlas _) (mem_chart_source H _)
  have h2 : ContMDiffAt I I n (chartAt H x).symm (chartAt H (h x) (h x)) :=
    contMDiffOn_chart_symm.contMDiffAt
      ((chartAt H x).open_target.mem_nhds (mem_chart_target H x))
  refine (h2.comp (h x) h1).congr_of_eventuallyEq ?_
  filter_upwards [(chartAt H (h x)).open_source.mem_nhds (mem_chart_source H (h x))] with z hz
  exact congrArg h.symm ((chartAt H (h x)).left_inv hz).symm

end Homeomorph
