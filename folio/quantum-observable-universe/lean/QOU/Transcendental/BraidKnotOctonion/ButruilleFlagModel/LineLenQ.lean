import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel.LineLenP

/-!
# Invariance and first derivatives of the tensors of the flag manifold, step 23 of 34: `line_lenQ`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.line_lenQ`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par) (g : SU 3) {u : E6}

variable (X : E6)

theorem line_lenQ : HasDerivAt (fun t : ℝ => lenQ (toC (0 + t • X))) 0 0 := by
  have z (i : Fin 3) : toC (0 + (0 : ℝ) • X) i = 0 := by rw [base_line, toC_zero]; rfl
  refine (((line_normSq (line_ptQ 0 X 0) ?_).add (line_normSq (line_toC 0 X 2) (z 2))).add
    (hasDerivAt_const _ _)).congr_deriv ?_
  · rw [ptQ_0, z, z, z]; simp
  · simp

end QOU.Eightfold.ButruilleNK.Flag
