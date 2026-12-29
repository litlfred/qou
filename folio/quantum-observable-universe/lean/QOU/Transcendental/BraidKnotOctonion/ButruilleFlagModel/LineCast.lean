import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel.LineNormSq

/-!
# Invariance and first derivatives of the tensors of the flag manifold, step 21 of 34: `line_cast`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.line_cast`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par) (g : SU 3) {u : E6}

theorem line_cast {f : ℝ → ℝ} {f' : ℝ} (h : HasDerivAt f f' 0) :
    HasDerivAt (fun t => (f t : ℂ)) (f' : ℂ) 0 :=
  HasFDerivAt.comp_hasDerivAt (f := f) (0 : ℝ) Complex.ofRealCLM.hasFDerivAt h

end QOU.Eightfold.ButruilleNK.Flag
