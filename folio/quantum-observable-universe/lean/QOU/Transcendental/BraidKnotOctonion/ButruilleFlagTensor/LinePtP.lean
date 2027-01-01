import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor.LineToC

/-!
# The invariant tensors of the flag manifold, step 25 of 31: `line_ptP`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.line_ptP`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par)

variable (g : SU 3) {u : E6}

theorem line_ptP (u v : E6) (i : Fin 3) :
    HasDerivAt (fun t : ℝ => ptP (toC (u + t • v)) i) (dP (toC v) i) 0 := by
  fin_cases i
  · exact hasDerivAt_const _ _
  · exact line_toC u v 0
  · exact line_toC u v 1

end QOU.Eightfold.ButruilleNK.Flag
