import BraidKnotOctonion.SpecialUnitaryTwoCoordinates
import MathlibExt.DotCross
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# The gnomonic chart of `S³ = SU(2)`, step 1 of 19: `continuous_entry`

The overview is in `QOU.Transcendental.BraidKnotOctonion.SU2GnomonicChart`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.continuous_entry`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped ContDiff Topology
open MathlibExt.DotCross

/-- The space of imaginary quaternions. -/
abbrev V3 := Fin 3 → ℝ

theorem continuous_entry (i j : Fin 2) : Continuous fun p : SU 2 => p.1 i j :=
  (continuous_apply_apply i j).comp continuous_subtype_val

end QOU.Eightfold.ButruilleNK.SU2
