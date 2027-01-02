import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6.MoveMv

/-!
# The homogeneous nearly Kähler manifold `S⁶`, step 29 of 36: `met_zero`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.met_zero`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

variable (g : G2) {u : E6}

theorem met_zero (v w : E6) : metE 0 v w = dotE v w := by
  rw [met_apply, fac_zero, map_zero]; simp

end QOU.Eightfold.ButruilleNK.S6
