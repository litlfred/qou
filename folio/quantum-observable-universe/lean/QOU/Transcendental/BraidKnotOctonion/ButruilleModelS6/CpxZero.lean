import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6.MetZero

/-!
# The homogeneous nearly Kähler manifold `S⁶`, step 30 of 36: `cpx_zero`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.cpx_zero`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

variable (g : G2) {u : E6}

theorem cpx_zero (v : E6) : cpxE 0 v = J₀ v := by
  change facE 0 • (J₀ v + crossE 0 v - omE 0 v • (0 : E6)) = _
  rw [fac_zero, map_zero, smul_zero, sub_zero, one_smul]; exact add_zero _

end QOU.Eightfold.ButruilleNK.S6
