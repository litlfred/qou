import BraidKnotOctonion.FlagCell
import QOU.Transcendental.BraidKnotOctonion.InvariantTensorNearlyKahler
import QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Topology.Algebra.Group.Quotient

/-!
# The chart of the flag manifold `SU(3)/U(1)²`, step 1 of 16: `continuous_entry`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.continuous_entry`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem continuous_entry (i j : Fin 3) : Continuous fun g : SU 3 => g.1 i j :=
  (continuous_apply j).comp ((continuous_apply i).comp continuous_subtype_val)

end QOU.Eightfold.ButruilleNK.Flag
