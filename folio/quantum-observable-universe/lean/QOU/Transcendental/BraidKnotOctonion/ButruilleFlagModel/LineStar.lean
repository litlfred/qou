import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel.CpxZero

/-!
# Invariance and first derivatives of the tensors of the flag manifold, step 19 of 34: `line_star`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.line_star`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par) (g : SU 3) {u : E6}

theorem line_star {f : ℝ → ℂ} {f' : ℂ} (h : HasDerivAt f f' 0) :
    HasDerivAt (fun t => star (f t)) (star f') 0 :=
  HasFDerivAt.comp_hasDerivAt (f := f) (0 : ℝ)
    (Complex.conjCLE : ℂ →L[ℝ] ℂ).hasFDerivAt h

end QOU.Eightfold.ButruilleNK.Flag
