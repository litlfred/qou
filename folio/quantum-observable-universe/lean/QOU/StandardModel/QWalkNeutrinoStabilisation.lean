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

Stated over a commutative ring with `q` a unit and `q² + 1 = u` a unit (base-ring rule §7c),
so `z_D = q³·u⁻¹`; over a field this is `q ≠ 0`, `q² + 1 ≠ 0`. The difference holds for every
`z`, not only `z_D`: `τ_M(σ₁) = z` and `τ_M(σ₁⁻¹) = z − (q − q⁻¹)`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.QWalkNeutrinoStabilisation

open QOU.Core.QWalkHeatFactor
open QOU.StandardModel.NeutrinoUnknotSweedlerLift (stabMarkovTrace stabPos stabNeg)

variable {R : Type*} [CommRing R]

/-- **Preference = framed-stabilisation difference**, at every Markov parameter `z` (in
particular the corpus `z_D = q³/(q² + 1)`). -/
theorem firstMoment_eq_stab_diff (q : Rˣ) (z : R) :
    firstMoment q =
      stabMarkovTrace ((q : R) - ((q⁻¹ : Rˣ) : R)) z stabPos -
        stabMarkovTrace ((q : R) - ((q⁻¹ : Rˣ) : R)) z stabNeg := by
  rw [firstMoment_eq]
  simp only [stabMarkovTrace, QOU.StandardModel.NeutrinoUnknotSweedlerLift.stabToHecke2, stabPos,
    stabNeg]
  ring

/-- The sum of the two framed stabilisations under the corpus Markov trace,
`z_D = q³·(q² + 1)⁻¹`: it is `(q⁴ + 1)·q⁻¹·(q² + 1)⁻¹`. -/
theorem stab_sum_eq (q u : Rˣ) (hu : (u : R) = (q : R) ^ 2 + 1) :
    stabMarkovTrace ((q : R) - ((q⁻¹ : Rˣ) : R)) ((q : R) ^ 3 * ((u⁻¹ : Rˣ) : R)) stabPos +
        stabMarkovTrace ((q : R) - ((q⁻¹ : Rˣ) : R)) ((q : R) ^ 3 * ((u⁻¹ : Rˣ) : R)) stabNeg =
      ((q : R) ^ 4 + 1) * ((q⁻¹ : Rˣ) : R) * ((u⁻¹ : Rˣ) : R) := by
  simp only [stabMarkovTrace, QOU.StandardModel.NeutrinoUnknotSweedlerLift.stabToHecke2, stabPos,
    stabNeg]
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := q.mul_inv
  have hu' : (u : R) * ((u⁻¹ : Rˣ) : R) = 1 := u.mul_inv
  linear_combination
    ((q : R) - 2 * (q : R) ^ 3 * ((u⁻¹ : Rˣ) : R)) * hq +
      ((q⁻¹ : Rˣ) : R) * ((q : R) ^ 2 - 1) * hu' -
      ((u⁻¹ : Rˣ) : R) * ((q⁻¹ : Rˣ) : R) * ((q : R) ^ 2 - 1) * hu

end QOU.StandardModel.QWalkNeutrinoStabilisation
