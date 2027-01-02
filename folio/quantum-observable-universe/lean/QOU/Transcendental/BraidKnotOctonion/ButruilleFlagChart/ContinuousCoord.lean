import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagChart.InvSq

/-!
# The chart of the flag manifold `SU(3)/U(1)²`, step 10 of 16: `continuous_coord`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.continuous_coord`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

/-- The element of `SU(3)` over a point of the big cell. -/
noncomputable def sectM (x : C3) : SU 3 :=
  cellSect x (invP x) (invQ x) (inv_sq (lenP_pos x)) (inv_sq (lenQ_pos x))

theorem continuous_coord (i : Fin 3) : Continuous fun x : C3 => x i := continuous_apply i

end QOU.Eightfold.ButruilleNK.Flag
