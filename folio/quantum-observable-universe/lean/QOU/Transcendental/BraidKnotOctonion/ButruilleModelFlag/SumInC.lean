import QOU.Transcendental.BraidKnotOctonion.ButruilleModelFlag.ToCInC

/-!
# The homogeneous nearly Kähler manifold `SU(3)/U(1)²`, step 8 of 9: `sum_inC`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleModelFlag`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.sum_inC`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped Manifold ContDiff Topology

open MathlibExt.FlagFrame

theorem sum_inC (v : E6) : v = inC 0 (toC v 0) + inC 1 (toC v 1) + inC 2 (toC v 2) := by
  refine toC_inj ?_
  change _ = toCL _
  rw [map_add, map_add]
  change toC v = toC _ + toC _ + toC _
  rw [toC_inC, toC_inC, toC_inC]
  refine funext3 ?_ ?_ ?_ <;> simp

end QOU.Eightfold.ButruilleNK.Flag
