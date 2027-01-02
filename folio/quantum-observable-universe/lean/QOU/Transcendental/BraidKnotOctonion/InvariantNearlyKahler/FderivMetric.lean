import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler.ContDiffAtEndo

/-!
# Invariant nearly Kähler structures on homogeneous spaces, step 28 of 30: `fderiv_metric`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.InvariantHermitian.fderiv_metric`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

namespace InvariantHermitian

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] {C : ChartedAction G M}
  (D : InvariantHermitian C)

theorem fderiv_metric (x : C.Space) (a v w : E6) :
    fderiv ℝ (chartMetric (fun _ : C.Space => D.g₀) x v w) 0 a =
      metricDeriv D.g₀ (fderiv ℝ D.Θ 0) a v w := by
  rw [(D.metric_eventuallyEq x v w).fderiv_eq]
  have h1 := (D.g₀.hasFDerivAt.comp 0 (D.hasFDerivAt_coframe v)).clm_apply (D.hasFDerivAt_coframe w)
  have h2 := DFunLike.congr_fun h1.fderiv a
  refine h2.trans ?_
  simp [D.Θ_zero, metricDeriv, add_comm]

end InvariantHermitian

end QOU.Eightfold.ButruilleNK
