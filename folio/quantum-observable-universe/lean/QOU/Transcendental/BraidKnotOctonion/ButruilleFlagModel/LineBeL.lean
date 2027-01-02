import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel.LineEeC

/-!
# Invariance and first derivatives of the tensors of the flag manifold, step 28 of 34: `line_beL`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.line_beL`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par) (g : SU 3) {u : E6}

variable (X : E6)

theorem line_beL (v : E6) : HasDerivAt (fun t : ℝ => beL (0 + t • X) v)
    (-(toC X 2 * toC v 0)) 0 :=
  (((line_toC 0 X 2).mul_const (toC v 0)).const_sub (toC v 1))

end QOU.Eightfold.ButruilleNK.Flag
