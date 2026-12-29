import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel.LineNfP

/-!
# Invariance and first derivatives of the tensors of the flag manifold, step 25 of 34: `line_nfQ`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.line_nfQ`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par) (g : SU 3) {u : E6}

variable (X : E6)

theorem line_nfQ : HasDerivAt (fun t : ℝ => nfQ (0 + t • X)) 0 0 :=
  ((line_lenQ X).fun_inv (lenQ_pos _).ne').congr_deriv (by simp)

end QOU.Eightfold.ButruilleNK.Flag
