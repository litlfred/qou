import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6.HasFDerivAtMv

/-!
# The homogeneous nearly Kähler manifold `S⁶`, step 18 of 36: `met_mv`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.met_mv`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

variable (g : G2) {u : E6}

theorem met_mv (h : 0 < G2.lin g (aff u) 0) (v w : E6) :
    metE (mv g u) (fderiv ℝ (mv g) u v) (fderiv ℝ (mv g) u w) = metE u v w := by
  rw [(hasFDerivAt_mv g h.ne').fderiv]
  refine (met_proj h (lin_dot_aff g u) _ _).trans ?_
  change _ - _ * ((_ ⬝ᵥ G2.lin g (ins v)) * (_ ⬝ᵥ G2.lin g (ins w))) = _
  rw [met_apply, G2.dot_lin, G2.dot_lin, aff_dot, aff_dot]
  exact congrArg (fun t => facE u * facE u * t - _) (G2.dot_lin g _ _)

end QOU.Eightfold.ButruilleNK.S6
