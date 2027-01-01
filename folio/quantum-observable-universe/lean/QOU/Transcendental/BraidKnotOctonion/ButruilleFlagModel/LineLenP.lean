import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel.LineCast

/-!
# Invariance and first derivatives of the tensors of the flag manifold, step 22 of 34: `line_lenP`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.line_lenP`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par) (g : SU 3) {u : E6}

variable (X : E6)

theorem line_lenP : HasDerivAt (fun t : ℝ => lenP (toC (0 + t • X))) 0 0 := by
  have z (i : Fin 3) : toC (0 + (0 : ℝ) • X) i = 0 := by rw [base_line, toC_zero]; rfl
  refine (((hasDerivAt_const _ _).add (line_normSq (line_toC 0 X 0) (z 0))).add
    (line_normSq (line_toC 0 X 1) (z 1))).congr_deriv ?_
  simp

end QOU.Eightfold.ButruilleNK.Flag
