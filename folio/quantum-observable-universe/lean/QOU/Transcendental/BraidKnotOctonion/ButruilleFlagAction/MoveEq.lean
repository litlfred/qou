import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAction.MemSource

/-!
# The action of `SU(3)` on the flag manifold, step 5 of 15: `move_eq`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAction`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.move_eq`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

/-- The action of `g` in complex coordinates. -/
noncomputable def moveC (g : SU 3) (u : E6) : C3 :=
  act (lin g) (lin' g) (den0 g u)⁻¹ (den2 g u)⁻¹ (toC u)

theorem move_eq (g : SU 3) (u : E6) : chartM (g • chartM.symm u) = ofC (moveC g u) :=
  congrArg ofC (coordC_mul_sect (toC u) _ _ g)

end QOU.Eightfold.ButruilleNK.Flag
