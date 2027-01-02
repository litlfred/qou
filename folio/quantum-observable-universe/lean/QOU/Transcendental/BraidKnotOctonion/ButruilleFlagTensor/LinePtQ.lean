import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor.LinePtP
import Mathlib.Analysis.Calculus.Deriv.Add

/-!
# The invariant tensors of the flag manifold, step 26 of 31: `line_ptQ`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagTensor`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.line_ptQ`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par)

variable (g : SU 3) {u : E6}

theorem line_ptQ (u v : E6) (i : Fin 3) :
    HasDerivAt (fun t : ℝ => ptQ (toC (u + t • v)) i) (dQ (toC u) (toC v) i) 0 := by
  fin_cases i
  · refine (((line_toC u v 0).mul (line_toC u v 2)).sub (line_toC u v 1)).congr_deriv ?_
    rw [zero_smul, add_zero]
    change _ = toC u 0 * toC v 2 + toC u 2 * toC v 0 - toC v 1
    ring
  · exact (line_toC u v 2).neg
  · exact hasDerivAt_const _ _

end QOU.Eightfold.ButruilleNK.Flag
