import QOU.Transcendental.MathlibExt.KhesinClosed.Boundary.InteriorOpen

/-!
# The interior is a manifold without boundary

An open set of interior points of a manifold with corners is itself a manifold (Mathlib's charted
structure on `Opens`), and every one of its points is interior in its own chart
(`interior_opens`). So on the open submanifold `interiorOpens I M` the closed proof's interior
hypothesis holds automatically; only compactness and simple connectivity are lost. This is the
setting of the orbits-away route for the boundary case.

Archimedean step: T0 none (chart restriction)
-/

set_option autoImplicit false
open Set Filter Topology TopologicalSpace
open scoped Manifold ContDiff

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- On an open set, the chart at a point sends it where the ambient chart does. -/
lemma extChartAt_opens_self (U : Opens M) (y : U) :
    extChartAt I y y = extChartAt I (y : M) (y : M) := rfl

/-- **Every point of an open set of interior points is interior in the open submanifold.** -/
theorem interior_opens (U : Opens M) (hU : (U : Set M) ⊆ interiorPoints I M) (y : U) :
    extChartAt I y y ∈ interior (range I) := by
  rw [extChartAt_opens_self]; exact hU y.2

variable [IsManifold I 1 M]

/-- The interior, as an open subset. -/
def interiorOpens (I : ModelWithCorners ℝ KhesinCorrected.E3 H) (M : Type*) [TopologicalSpace M]
    [ChartedSpace H M] [IsManifold I 1 M] : Opens M :=
  ⟨interiorPoints I M, isOpen_interiorPoints⟩

/-- Every point of the interior submanifold is interior. -/
theorem interior_interiorOpens (y : interiorOpens I M) :
    extChartAt I y y ∈ interior (range I) :=
  interior_opens _ subset_rfl y

end MathlibExt.KhesinClosed
