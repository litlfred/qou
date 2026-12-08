import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.HasDerivAtLogNegYpairSnd

/-!
# `FiveTwoEnvelopeInstance`, step 11 of 61: `pairIm_pos`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 pairIm_pos
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-! ## `heⱼ` at the pair — the four regime bounds, instantiated

`FiveTwoPairSaddle` reduces `heⱼ` at the pair to `|argSum x y| < 2π` and proves
that bound in four regimes, for an abstract `(x, y)` with `Im y > 0`. This
section supplies the regime hypotheses from the concrete labelling.

The dispatch is on `Re y = cos φ − t/2` (`re_Ypair_eq`) and the sign of `cos φ`,
and it is *exhaustive by construction* rather than by inspection: `t > 0` makes
`Re y > 0` force `cos φ > 0`, which is what collapses what looks like four cases
into three.

⚠ `sin φ ≥ 0` is not enough for the divisor sign fact. `im_div_Ypair_fst_pos`
carries `0 < x.im`, i.e. **strictly** `sin φ > 0`, and `envelopeS_total` needs the
derivative on `Ico 0 π`, which contains `φ = 0`. The endpoint is handled
separately: `sin φ = 0` with `0 ≤ φ < π` forces `φ = 0`, where `x = 1` and the
fact is `Im y > 0` outright. Dropping the `Ico` hypothesis and working on the
open interval would have left a hole exactly at the point transport starts
from. -/

theorem pairIm_pos {φ : ℝ} (h : pairDisc φ < 0) : 0 < pairIm φ := by
  have hd : 0 < pairNegDisc φ := by rw [pairNegDisc_eq_neg]; linarith
  exact div_pos (Real.sqrt_pos.2 hd) two_pos

end QOU.QBeta.FiveTwoDeformedSaddle
