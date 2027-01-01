import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6.MoveEq

/-!
# The homogeneous nearly Kähler manifold `S⁶`, step 26 of 36: `mem_source`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.mem_source`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

variable (g : G2) {u : E6}

theorem mem_source (g : G2) (u : E6) : g • chart.symm u ∈ chart.source ↔ 0 < G2.lin g (aff u) 0 := by
  change 0 < G2.lin g (facE u • aff u) 0 ↔ _
  rw [map_smul, Pi.smul_apply, smul_eq_mul, mul_pos_iff_of_pos_left (fac_pos u)]

end QOU.Eightfold.ButruilleNK.S6
