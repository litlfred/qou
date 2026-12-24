import QOU.BraidsAndKnots.ForcedLinkNormalisationAlgebraic
import QOU.Transcendental.HeckeTemperleyLieb.ForcedLinkBondCounting
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Positivity

set_option autoImplicit false

/-!
# Convention-`D` Normalised Bond Energy (`-ln(q/(q²+1)) = ln((q²+1)/q)`)

The division-free `[CommRing R]` Markov-move forcing, branch-mixture invariance, convention-`D`
identities, and `MarkovTrace` evaluation live in `QOU.BraidsAndKnots.ForcedLinkNormalisationAlgebraic`;
the uniform `(A - 1)` bond-counting sum lives in
`QOU.Transcendental.HeckeTemperleyLieb.ForcedLinkBondCounting`. This file retains the single
real-logarithm inversion identity `convD_bondEnergy`.

-- Ref: [jones1987] https://doi.org/10.2307/1971403
Archimedean step: T3 convD_bondEnergy
-/

namespace QOU.MathlibExt.ForcedLinkNormalisation

/-- **The normalised bond energy is `ln [2]_q`**: `−ln(q/(q²+1)) = ln((q²+1)/q)` for real `q > 0`. -/
theorem convD_bondEnergy (q : ℝ) (_hq : 0 < q) :
    -Real.log (q / (q ^ 2 + 1)) = Real.log ((q ^ 2 + 1) / q) := by
  rw [← Real.log_inv, inv_div]

end QOU.MathlibExt.ForcedLinkNormalisation
