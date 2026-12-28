import QOU.Transcendental.BraidKnotOctonion.InvariantTensorNearlyKahler.EndoEventuallyEq

/-!
# Invariant nearly Kähler structures from tensor fields in one chart, step 4 of 6: `fderiv_metric`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantTensorNearlyKahler`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.InvariantTensors.fderiv_metric`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology

open Filter

namespace InvariantTensors

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] {C : ChartedAction G M}
  (D : InvariantTensors C)

theorem fderiv_metric (x : C.Space) (a v w : E6) :
    fderiv ℝ (chartMetric (fun _ : C.Space => D.g 0) x v w) 0 a = fderiv ℝ D.g 0 a v w := by
  rw [(D.metric_eventuallyEq x v w).fderiv_eq]
  have h1 := ((D.g_smooth.differentiableAt (by simp)).hasFDerivAt.clm_apply
    (hasFDerivAt_const v 0)).clm_apply (hasFDerivAt_const w 0)
  refine (DFunLike.congr_fun h1.fderiv a).trans ?_
  simp

end InvariantTensors

end QOU.Eightfold.ButruilleNK
