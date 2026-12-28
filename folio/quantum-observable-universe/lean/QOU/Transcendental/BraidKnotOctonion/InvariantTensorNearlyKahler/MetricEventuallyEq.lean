import QOU.Transcendental.BraidKnotOctonion.InvariantTensorNearlyKahler.Transition

/-!
# Step 2 of 6: `metric_eventuallyEq`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantTensorNearlyKahler`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.InvariantTensors.metric_eventuallyEq`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology

open Filter

namespace InvariantTensors

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] {C : ChartedAction G M}
  (D : InvariantTensors C)

/-- The metric in the chart at `x`. -/
theorem metric_eventuallyEq (x : C.Space) (v w : E6) :
    chartMetric (fun _ : C.Space => D.g 0) x v w =ᶠ[𝓝 0] fun u => D.g u v w := by
  refine eventually_of_mem (InvariantHermitian.target_mem (C := C)) fun u hu => ?_
  obtain ⟨h, h1, h2, h3⟩ := transition x hu
  have h4 := D.g_move h u hu h1 v w
  rw [h2, ← h3] at h4
  exact h4

end InvariantTensors

end QOU.Eightfold.ButruilleNK
