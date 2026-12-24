import QOU.Transcendental.Nuclear.FiveTwoEnvelopeWiring
import QOU.Transcendental.Nuclear.FiveTwoEnvelopeWiring.ReDVdyMulEqZeroOfReal
import QOU.Transcendental.Nuclear.FiveTwoLevelSevenBridge
import QOU.Transcendental.Nuclear.FiveTwoLevelSevenBridge.CorrSumEqNegPiSq
import QOU.Transcendental.Nuclear.FiveTwoExtendIdentification
import QOU.Transcendental.Nuclear.FiveTwoExtendIdentification.ExtendEqReCRogersL
import QOU.Transcendental.MathlibExt.FiveTwoAbelFiveTerm.ExtendedSum

/-!
# `S(π) = −π²/2`, assembled — bean `qou-asem`

Four proved pieces, composed:

| piece | statement |
|---|---|
| `extended_sum` | `Σₖ (2·extend L(wₖ) + extend L(−wₖ)) = π²/2` |
| `extend_eq_re_cRogersL` | `extend = Re` of the **analytic** Rogers `L` (`qou-rstq` item 4) |
| `levelSeven_orbit_data` | the `wₖ` are the level-7 roots, negated |
| `corr_sum_eq_neg_pi_sq` | `Σⱼ corr yⱼ = −π²` |

giving `Σⱼ Re V(−1, yⱼ) = π²/2 − π² = −π²/2`.

## Why this could not be written before today

`extended_sum` is about the corpus's **piecewise** `extend`; `deformedV` is built
from the **analytic** `cLiTwoExt`. Until `extend_eq_re_cRogersL` (item 4) those
were different objects and the composition did not typecheck, let alone hold.
Route 32 G9 existed precisely to assert that gap, and is now rewritten.

## ⚠ What this is NOT

`S(0) = −3π²/2` **is** the 5₂ sum rule; `S(π) = −π²/2` is its value at the other
endpoint, and `S(0) = 3·S(π)`. So this assembles one endpoint of a transport
that **reformulates** the sum rule rather than approaching it. It is a
composition of proved parts, and the parts were the work.

**Gap A** (`qou-glbl`) is closed: `envelopeS_total_concrete_final`
(`FiveTwoEnvelopeInstance`) proves `S(π) = S(0) + π²` for the root labelling of
`FiveTwoRootLabelling`, which is differentiable off one collision point.

**The 5₂ sum rule is PROVED**: `QOU.QBeta.FiveTwoComplexPentagon.fiveTwo_saddle_sum_rule`
and `fiveTwoSaddleSumRule_holds`, sorry-free, standard axioms.

Archimedean step: T3 `deformedV_neg_one_eq`. The remaining 2 statement(s) of this file are one per module in the `FiveTwoLevelSevenAssembly/` chain; import `QOU.Transcendental.Nuclear.FiveTwoLevelSevenAssembly.SumReDeformedVAtNegOne` for all of them.

-/

namespace QOU.QBeta.FiveTwoLevelSevenAssembly

open QOU.MathlibExt QOU.QBeta.FiveTwoDeformedSaddle
open QOU.QBeta.FiveTwoExtendIdentification
open FiveTwoRogersExtend FiveTwoRogersReflection
open FiveTwoAbelFiveTerm

/-- **`V` at `x = −1` splits into two Rogers `L`s and the correction.**

`V(−1, y) = cLiTwoExt y + 2·cLiTwoExt(−y) + log(−y)²`, and subtracting
`2·L(−y) + L(y)` leaves exactly `corr`'s integrand. An identity in `ℂ`, before
any real part is taken. -/
theorem deformedV_neg_one_eq (y : ℂ) :
    deformedV (-1, y)
      = (cRogersL (-y) + cRogersL (-y) + cRogersL y)
        + (Complex.log (-y) ^ 2 - Complex.log (-y) * Complex.log (1 + y)
            - Complex.log y * Complex.log (1 - y) / 2) := by
  simp only [deformedV, cRogersL]
  have h1 : ((-1 : ℂ)) * y = -y := by ring
  have h2 : y / ((-1 : ℂ)) = -y := by ring
  have h3 : (1 : ℂ) - (-y) = 1 + y := by ring
  rw [h1, h2, h3]
  ring


end QOU.QBeta.FiveTwoLevelSevenAssembly
