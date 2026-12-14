import QOU.Transcendental.Nuclear.FiveTwoRootLabelling.HasDerivAtYpairSndReal

/-!
# `FiveTwoRootLabelling`, step 29 of 37: `Ypair_sum`

Split from `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoRootLabelling.lean`.

Archimedean step: T1 Ypair_sum
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Set Filter Topology _root_.MathlibExt

/-! ### 5a'. Vieta for the concrete labelling

`logSumA_eq_log` and `logSumB_eq_neg_log` — the `hA`/`hB` inputs to
`hasDerivAt_envelopeS` — take the three symmetric functions as hypotheses, in the
`x`-cleared form `x·e₁ = x²+1`, `x·e₂ = x²+x+1`, `e₃ = 1`. All three are
available here, and the first two reduce to the *same* fact: `2·(Re x)·x = x²+1`,
which is `unitCircle_quadratic`. The third is `gamma_rel`. -/

theorem Ypair_sum (φ : ℝ) : (Ypair φ).1 + (Ypair φ).2 = -((pairBeta φ : ℝ) : ℂ) :=
  otherRoots_sum _ _

end QOU.QBeta.FiveTwoDeformedSaddle
