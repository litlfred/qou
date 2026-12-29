import QOU.Transcendental.Zeta.HasseFractionalDividedPower.ImageSub

/-!
# `HasseFractionalDividedPower`, step 7 of 8: `hasDerivAt_sub`

Split from `QOU.Transcendental.Zeta.HasseFractionalDividedPower` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HasseFractionalDividedPower.lean`.

Archimedean step: T3 hasDerivAt_sub
-/

namespace QOU.Transcendental.Zeta.HasseFractionalDividedPower
open Set MeasureTheory Complex
open QOU.Transcendental.Zeta.HasseConvergence

theorem hasDerivAt_sub (t : ℝ) : HasDerivAt sub (Real.exp (-t)) t := by
  have h := ((Real.hasDerivAt_exp (-t)).comp t (hasDerivAt_neg t)).const_sub 1
  convert h using 1; (try (funext y; first | rfl | (simp only [Function.comp_def, Pi.div_apply, Pi.sub_apply, Pi.add_apply, Pi.mul_apply, Pi.neg_apply, id]; done) | (simp [Function.comp_def]; done) | (simp [Function.comp_def]; ring))); simp

end QOU.Transcendental.Zeta.HasseFractionalDividedPower
