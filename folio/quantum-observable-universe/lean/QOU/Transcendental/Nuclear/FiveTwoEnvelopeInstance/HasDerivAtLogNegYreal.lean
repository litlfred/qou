import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.LogSumBConcrete

/-!
# `FiveTwoEnvelopeInstance`, step 6 of 61: `hasDerivAt_log_neg_Yreal`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 hasDerivAt_log_neg_Yreal
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-! ### 2. The `log(−y)` derivatives, one route each -/

/-- **`Y₁` takes route 2**, and needs no hypothesis at all.

`hasDerivAt_log_neg_ofReal` is stated for a path of the form
`fun u => ((t u : ℝ) : ℂ)`; `Yreal` is *definitionally* that, which is the whole
reason it was built as the complexification of a real function rather than as a
`ℂ`-valued function that happens to be real. `log_neg_route` says route 1 is
**impossible** here — `−Y₁` is a negative real, squarely on `log`'s cut. -/
theorem hasDerivAt_log_neg_Yreal (φ : ℝ) :
    HasDerivAt (fun u => Complex.log (-Yreal u))
      (((realRootPath' φ : ℝ) : ℂ) / ((realRootPath φ : ℝ) : ℂ)) φ :=
  hasDerivAt_log_neg_ofReal (hasDerivAt_realRootPath' φ) (realRootPath_pos φ)

end QOU.QBeta.FiveTwoDeformedSaddle
