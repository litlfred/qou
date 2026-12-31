import QOU.Transcendental.MathlibExt.KhesinClosed.Boundary.InteriorChart

/-!
# The interior of a manifold with corners is open

`isOpen_interiorPoints`: the set of interior points is open. Near an interior point `x`, the chart
at `x` is continuous and sends `x` into the open interior of the range, so it sends nearby points
there too, and by `isInteriorPoint_of_chart` those points are interior in their own charts. The
interior is then an open submanifold, the setting where the closed proof can run on orbits that
stay away from the boundary.

Archimedean step: T0 continuity of a chart
-/

set_option autoImplicit false
open Set Filter Topology
open scoped Manifold ContDiff

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I 1 M]

/-- The points that are interior in their own chart. -/
def interiorPoints (I : ModelWithCorners ℝ KhesinCorrected.E3 H) (M : Type*) [TopologicalSpace M]
    [ChartedSpace H M] : Set M :=
  {y | extChartAt I y y ∈ interior (range I)}

/-- **The interior is open.** -/
theorem isOpen_interiorPoints : IsOpen (interiorPoints I M) := by
  rw [isOpen_iff_mem_nhds]
  intro x hx
  set e := extChartAt I x
  have h1 : e.source ∈ 𝓝 x := (isOpen_extChartAt_source x).mem_nhds (mem_extChartAt_source x)
  have h2 : e ⁻¹' interior (range I) ∈ 𝓝 x :=
    (continuousAt_extChartAt x).preimage_mem_nhds (isOpen_interior.mem_nhds hx)
  filter_upwards [h1, h2] with y hy hy'
  exact isInteriorPoint_of_chart hy hy'

end MathlibExt.KhesinClosed
