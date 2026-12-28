import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagChart.ToCOfC

/-!
# The chart of the flag manifold `SU(3)/U(1)²`, step 4 of 16: `isOpen_cell`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.isOpen_cell`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem isOpen_cell : IsOpen cell :=
  (isOpen_ne_fun (continuous_entry 0 0) continuous_const).inter
    (isOpen_ne_fun (continuous_entry 2 2) continuous_const)

end QOU.Eightfold.ButruilleNK.Flag
