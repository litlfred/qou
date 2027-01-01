import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel.LineSaL

/-!
# Invariance and first derivatives of the tensors of the flag manifold, step 30 of 34: `line_tcL`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.line_tcL`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par) (g : SU 3) {u : E6}

variable (X : E6)

theorem line_tcL (v : E6) : HasDerivAt (fun t : ℝ => tcL (0 + t • X) v)
    (-(star (toC X 0) * toC v 1)) 0 := by
  refine (((line_eeC X 2).mul (line_beL X v)).const_sub (toC v 2)).congr_deriv ?_
  rw [base_line, eeC_zero, beL_zero]; simp

end QOU.Eightfold.ButruilleNK.Flag
