import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel.LineTcL

/-!
# Invariance and first derivatives of the tensors of the flag manifold, step 31 of 34: `line_re`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagModel`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.line_re`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology

open MathlibExt.FlagFrame

variable (T : Par) (g : SU 3) {u : E6}

variable (X : E6)

theorem line_re {f h : ℝ → ℂ} {f' h' : ℂ} (hf : HasDerivAt f f' 0) (hh : HasDerivAt h h' 0) :
    HasDerivAt (fun t => (f t * star (h t)).re) (f' * star (h 0) + f 0 * star h').re 0 :=
  HasFDerivAt.comp_hasDerivAt (f := fun t => f t * star (h t)) (0 : ℝ) Complex.reCLM.hasFDerivAt
    (hf.mul (line_star hh))

end QOU.Eightfold.ButruilleNK.Flag
