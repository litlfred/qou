import Mathlib.Geometry.Manifold.ContMDiff.Atlas
import QOU.Transcendental.MathlibExt.PrincipalBundle.SU2.TransportCharts

/-!
# The homeomorphism is smooth for the structure it carries

Archimedean step: T3 Homeomorph.transport_contMDiff
-/

set_option autoImplicit false

open Set Topology Filter Manifold Metric
open scoped ContDiff

namespace Homeomorph

variable {E H X Y : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace H]
  [TopologicalSpace X] [TopologicalSpace Y] [ChartedSpace H Y] (h : X ≃ₜ Y)

variable (I : ModelWithCorners ℝ E H) (n : WithTop ℕ∞)

theorem transport_contMDiff [IsManifold I n Y] :
    letI := h.transportCharts (H := H)
    ContMDiff I I n h := by
  letI := h.transportCharts (H := H)
  haveI := h.transport_isManifold I n
  intro x
  have h1 : ContMDiffAt I I n (chartAt H x) x := contMDiffAt_of_mem_maximalAtlas
    (IsManifold.chart_mem_maximalAtlas x) (mem_chart_source H x)
  have h2 : ContMDiffAt I I n (chartAt H (h x)).symm (chartAt H x x) :=
    contMDiffOn_chart_symm.contMDiffAt
      ((chartAt H (h x)).open_target.mem_nhds (mem_chart_target H (h x)))
  refine (h2.comp x h1).congr_of_eventuallyEq ?_
  filter_upwards [(chartAt H x).open_source.mem_nhds (mem_chart_source H x)] with y hy
  have hy' : h y ∈ (chartAt H (h x)).source := by
    have : y ∈ (h.toOpenPartialHomeomorph ≫ₕ chartAt H (h x)).source := hy
    simpa using this
  exact ((chartAt H (h x)).left_inv hy').symm

end Homeomorph
