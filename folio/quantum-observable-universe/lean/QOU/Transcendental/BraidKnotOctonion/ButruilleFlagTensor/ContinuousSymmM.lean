import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAction
import BraidKnotOctonion.FlagParameters
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Calculus.Deriv.Inv

/-!
# The invariant tensors of the flag manifold, step 1 of 31: `continuous_symmM`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.continuous_symmM`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

theorem continuous_symmM : Continuous fun u : E6 => chartM.symm u :=
  continuous_quotient_mk'.comp (continuous_sectM.comp continuous_toC)

end QOU.Eightfold.ButruilleNK.Flag
