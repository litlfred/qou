import QOU.Core.QWalkHeatFactor
import QOU.StandardModel.NeutrinoUnknotSweedlerLift

/-!
# The `q`-walk's preference is the framed-stabilisation difference of the neutrino unknot

Bean `qou-l4t2`. Owner card (2026-12-04 ~19:18Z, "Chirality bit χ"): the walk's preference
`q − q⁻¹` is read as a candidate for the chirality bit χ, **as a conjecture**. This file proves
only the mathematical bridge. Carl: "two braid steps to define something that closes to a loop
(like neutrino)".

The corpus neutrino is the unknot `0₁`. Its two framed 2-strand stabilisations are `σ₁`
(writhe `+1`) and `σ₁⁻¹` (writhe `−1`). Under the corpus Markov trace (`z_D = q³/(q²+1)`,
`NeutrinoUnknotSweedlerLift.stab_markov_diff_and_ratio`), their difference is `q − q⁻¹`, and
that is the drift of the `q`-weighted walk (`QWalkHeatFactor.firstMoment`):

* `firstMoment_eq_stab_diff`: `firstMoment q = τ_M(σ₁) − τ_M(σ₁⁻¹)`.
* `stab_sum_eq`: the **sum** is `(q⁴ + 1)/(q(q² + 1))`, not `[2]_q`. The value `[2]_q` is the
  loop value of the unnormalised quantum trace (`QWalkHeatFactor.rate`). The corpus Markov
  trace is normalised so that the writhe-corrected value is `1/[2]_q`
  (`jones_writhe_normalised_eq`).

The mirror `σ₁ ↔ σ₁⁻¹` (`stabMirror`) exchanges the two, and `q ↦ q⁻¹` flips the drift
(`QWalkHeatFactor.firstMoment_inv`). No measured value enters.
-/

set_option autoImplicit false

namespace QOU.StandardModel.QWalkNeutrinoStabilisation

open QOU.Core.QWalkHeatFactor

variable {F : Type*} [Field F]

/-- **Preference = framed-stabilisation difference.** -/
theorem firstMoment_eq_stab_diff {q : F} (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    firstMoment (Units.mk0 q hq) =
      QOU.StandardModel.NeutrinoUnknotSweedlerLift.stabMarkovTrace (q - q⁻¹)
          (q ^ 3 / (q ^ 2 + 1)) QOU.StandardModel.NeutrinoUnknotSweedlerLift.stabPos -
        QOU.StandardModel.NeutrinoUnknotSweedlerLift.stabMarkovTrace (q - q⁻¹)
          (q ^ 3 / (q ^ 2 + 1)) QOU.StandardModel.NeutrinoUnknotSweedlerLift.stabNeg := by
  rw [(QOU.StandardModel.NeutrinoUnknotSweedlerLift.stab_markov_diff_and_ratio hq hq2).2.2.1,
    firstMoment_eq]
  simp

/-- The sum of the two framed stabilisations under the corpus Markov trace. -/
theorem stab_sum_eq {q : F} (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) :
    QOU.StandardModel.NeutrinoUnknotSweedlerLift.stabMarkovTrace (q - q⁻¹)
          (q ^ 3 / (q ^ 2 + 1)) QOU.StandardModel.NeutrinoUnknotSweedlerLift.stabPos +
        QOU.StandardModel.NeutrinoUnknotSweedlerLift.stabMarkovTrace (q - q⁻¹)
          (q ^ 3 / (q ^ 2 + 1)) QOU.StandardModel.NeutrinoUnknotSweedlerLift.stabNeg =
      (q ^ 4 + 1) / (q * (q ^ 2 + 1)) := by
  rw [(QOU.StandardModel.NeutrinoUnknotSweedlerLift.stab_markov_diff_and_ratio hq hq2).1,
    (QOU.StandardModel.NeutrinoUnknotSweedlerLift.stab_markov_diff_and_ratio hq hq2).2.1]
  field_simp

end QOU.StandardModel.QWalkNeutrinoStabilisation
