import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel.LineLenQ

/-!
# Invariance and first derivatives of the tensors of the flag manifold, step 24 of 34: `line_nfP`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.line_nfP`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par) (g : SU 3) {u : E6}

variable (X : E6)

theorem line_nfP : HasDerivAt (fun t : ℝ => nfP (0 + t • X)) 0 0 :=
  ((line_lenP X).fun_inv (lenP_pos _).ne').congr_deriv (by simp)

end QOU.Eightfold.ButruilleNK.Flag
