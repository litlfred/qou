import QOU.Transcendental.Nuclear.BarOddLadderShape.EventuallySignFlipS
import QOU.Transcendental.Nuclear.LeverLogDerivative
import Mathlib.Order.Filter.Basic
import Mathlib.Analysis.Calculus.MeanValue

/-!
# `BarOddLadderShape`, step 4 of 4: `hasDerivAt_S_at_qstar`

Split from `QOU.Transcendental.Nuclear.BarOddLadderShape` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_S_at_qstar
-/

set_option autoImplicit false


namespace QOU.QBeta

open Filter

namespace BarOddLadderShape

variable {S A u : ℝ → ℝ} {qstar A' : ℝ}


/-- **The S-slope at `q*` is exactly the pure static lever `A′/u(q*)³`**:
because `A(q*) = 0`, the log-derivative correction of the
`LeverLogDerivative` decomposition vanishes identically at `q*` — the
one-anchor derivative gate is exact there, for any `u`-derivative `u'`. -/
theorem hasDerivAt_S_at_qstar [h : BarOddLadderShape S A u qstar A']
    {u' : ℝ} (hu : HasDerivAt u u' qstar) :
    HasDerivAt S (A' / u qstar ^ 3) qstar := by
  have hS : S = fun q => A q / u q ^ 3 := funext h.ladder
  have hd := QOU.QBeta.LeverLogDerivative.hasDerivAt_div_pow_three
    h.deriv_at_qstar hu (h.u_pos qstar).ne'
  rw [hS]
  convert hd using 1
  rw [h.zero_at_qstar]
  ring


end BarOddLadderShape
end QOU.QBeta
