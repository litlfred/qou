import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler.TargetMem

/-!
# Invariant nearly Kähler structures on homogeneous spaces, step 23 of 30: `hasFDerivAt_coframe`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.InvariantHermitian.hasFDerivAt_coframe`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

namespace InvariantHermitian

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] {C : ChartedAction G M}
  (D : InvariantHermitian C)

theorem hasFDerivAt_coframe (v : E6) :
    HasFDerivAt (fun u => D.Θ u v) ((fderiv ℝ D.Θ 0).flip v) 0 := by
  have h := (D.Θ_smooth.differentiableAt (by simp)).hasFDerivAt.clm_apply (hasFDerivAt_const v 0)
  refine h.congr_fderiv ?_
  ext1 a
  simp

end InvariantHermitian

end QOU.Eightfold.ButruilleNK
