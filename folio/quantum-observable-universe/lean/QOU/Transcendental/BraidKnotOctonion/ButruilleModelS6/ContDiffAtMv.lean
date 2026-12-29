import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6.MemSource

/-!
# The homogeneous nearly Kähler manifold `S⁶`, step 27 of 36: `contDiffAt_mv`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.contDiffAt_mv`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

variable (g : G2) {u : E6}

theorem contDiffAt_mv (g : G2) (u : E6) (h : G2.lin g (aff u) 0 ≠ 0) : ContDiffAt ℝ ∞ (mv g) u := by
  have h1 : ContDiff ℝ ∞ fun u => G2.lin g (aff u) :=
    (LinearMap.toContinuousLinearMap (G2.lin g)).contDiff.comp
      (contDiff_const.add (LinearMap.toContinuousLinearMap ins).contDiff)
  exact (((contDiff_apply ℝ (fun _ => ℝ) (0 : Fin 7)).comp h1).contDiffAt.inv h).smul
    ((LinearMap.toContinuousLinearMap tl).contDiff.comp h1).contDiffAt

end QOU.Eightfold.ButruilleNK.S6
