import QOU.Transcendental.BraidKnotOctonion.InvariantTensorNearlyKahler.FderivMetric

/-!
# Invariant nearly Kähler structures from tensor fields in one chart, step 5 of 6: `fderiv_endo`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantTensorNearlyKahler`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.InvariantTensors.fderiv_endo`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology

open Filter

namespace InvariantTensors

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] {C : ChartedAction G M}
  (D : InvariantTensors C)

theorem fderiv_endo (x : C.Space) (a v : E6) :
    fderiv ℝ (chartEndo (fun _ : C.Space => D.J 0) x v) 0 a = fderiv ℝ D.J 0 a v := by
  rw [(D.endo_eventuallyEq x v).fderiv_eq]
  have h1 := (D.J_smooth.differentiableAt (by simp)).hasFDerivAt.clm_apply
    (hasFDerivAt_const v 0)
  refine (DFunLike.congr_fun h1.fderiv a).trans ?_
  simp

end InvariantTensors

end QOU.Eightfold.ButruilleNK
