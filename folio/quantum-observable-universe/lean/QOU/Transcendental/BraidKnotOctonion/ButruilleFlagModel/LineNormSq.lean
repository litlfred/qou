import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel.LineStar

/-!
# Invariance and first derivatives of the tensors of the flag manifold, step 20 of 34: `line_normSq`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.line_normSq`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par) (g : SU 3) {u : E6}

theorem line_normSq {f : ℝ → ℂ} {f' : ℂ} (h : HasDerivAt f f' 0) (h0 : f 0 = 0) :
    HasDerivAt (fun t => Complex.normSq (f t)) 0 0 := by
  have hr : HasDerivAt (fun t => (f t).re) f'.re 0 :=
    HasFDerivAt.comp_hasDerivAt (f := f) (0 : ℝ) Complex.reCLM.hasFDerivAt h
  have hi : HasDerivAt (fun t => (f t).im) f'.im 0 :=
    HasFDerivAt.comp_hasDerivAt (f := f) (0 : ℝ) Complex.imCLM.hasFDerivAt h
  refine ((hr.mul hr).add (hi.mul hi)).congr_deriv ?_
  rw [h0]; simp

end QOU.Eightfold.ButruilleNK.Flag
