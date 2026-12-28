import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagChart.IsOpenCell

/-!
# The chart of the flag manifold `SU(3)/U(1)²`, step 5 of 16: `isOpen_cellM`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.isOpen_cellM`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem isOpen_cellM : IsOpen cellM := by
  refine isOpen_coinduced.mpr ?_
  have h : (fun g : SU 3 => (g : FlagM)) ⁻¹' cellM = cell := Set.ext mk_mem_cellM
  exact h ▸ isOpen_cell

end QOU.Eightfold.ButruilleNK.Flag
