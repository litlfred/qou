import QOU.Transcendental.BraidKnotOctonion.InvariantTensorNearlyKahler.MetricEventuallyEq

/-!
# Step 3 of 6: `endo_eventuallyEq`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantTensorNearlyKahler`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.InvariantTensors.endo_eventuallyEq`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology

open Filter

namespace InvariantTensors

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] {C : ChartedAction G M}
  (D : InvariantTensors C)

/-- The almost complex structure in the chart at `x`. -/
theorem endo_eventuallyEq (x : C.Space) (v : E6) :
    chartEndo (fun _ : C.Space => D.J 0) x v =ᶠ[𝓝 0] fun u => D.J u v := by
  refine eventually_of_mem (InvariantHermitian.target_mem (C := C)) fun u hu => ?_
  obtain ⟨h, h1, h2, h3⟩ := transition x hu
  have h4 := D.J_move h u hu h1 v
  rw [h2, ← h3] at h4
  exact (congrArg _ h4).trans (InvariantHermitian.chart_comp x hu _)

end InvariantTensors

end QOU.Eightfold.ButruilleNK
