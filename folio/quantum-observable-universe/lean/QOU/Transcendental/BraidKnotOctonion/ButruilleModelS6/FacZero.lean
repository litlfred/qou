import QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6.FacSq

/-!
# The homogeneous nearly Kähler manifold `S⁶`, step 5 of 36: `fac_zero`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelS6`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.S6.fac_zero`
-/

namespace QOU.Eightfold.ButruilleNK.S6

open scoped ContDiff Topology

open MathlibExt.CrossSeven

theorem fac_zero : facE 0 = 1 := by simp [facE, aff_dot_aff]

end QOU.Eightfold.ButruilleNK.S6
