import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6.MetMv

/-!
# The homogeneous nearly Kähler manifold `S⁶`, step 19 of 36: `cpx_mv`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.cpx_mv`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

variable (g : G2) {u : E6}

theorem cpx_mv (h : 0 < G2.lin g (aff u) 0) (v : E6) :
    cpxE (mv g u) (fderiv ℝ (mv g) u v) = fderiv ℝ (mv g) u (cpxE u v) := by
  rw [(hasFDerivAt_mv g h.ne').fderiv]
  refine (cpx_proj h (lin_dot_aff g u) _).trans ?_
  change facE u • dproj _ (cross7 _ (G2.lin g (ins v))) = dproj _ (G2.lin g (ins (cpxE u v)))
  have h1 (z : V7 ℝ) (c : ℝ) : dproj (G2.lin g (aff u)) (G2.lin g (z - c • aff u)) =
      dproj (G2.lin g (aff u)) (G2.lin g z) := by
    rw [map_sub, map_smul, map_sub, map_smul, dproj_self h.ne', smul_zero, sub_zero]
  rw [G2.cross_lin, cpx_apply, map_smul, map_smul, map_smul, ins_dproj (by rw [aff_zero]; simp),
    aff_zero, inv_one, one_smul, h1]

end QOU.Eightfold.ButruilleNK.S6
