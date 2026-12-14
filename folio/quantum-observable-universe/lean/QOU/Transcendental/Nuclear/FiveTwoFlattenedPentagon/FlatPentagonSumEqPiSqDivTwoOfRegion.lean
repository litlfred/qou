import QOU.Transcendental.Nuclear.FiveTwoFlattenedPentagon.FlatPentagonSumOfReal

/-!
# `FiveTwoFlattenedPentagon`, step 7 of 11: `flatPentagonSum_eq_pi_sq_div_two_of_region`

Split from `QOU.Transcendental.Nuclear.FiveTwoFlattenedPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoFlattenedPentagon.lean`.

Archimedean step: T3 flatPentagonSum_eq_pi_sq_div_two_of_region
-/

namespace QOU.QBeta.FiveTwoFlattenedPentagon
open QOU.MathlibExt _root_.FiveTwo QOU.QBeta.FiveTwoComplexPentagon

/-- **The flattened five-term identity on a regular region reaching the reals.**

    Σ flatRogers = π²/2

with `y` real in `(0,1)`, on any open connected set of `x` that stays regular and
contains a real point of `(0,1)`. The hypothesis is regularity **only** —
differentiability of the five terms — with no branch condition to check anywhere,
which is precisely what `FiveTwoComplexPentagon` could not say.

⚠ It is still a region hypothesis, so it does not reach `(y₁, ȳ₁)` and does not
touch `Vol(5₂)`. **The 5₂ sum rule is PROVED**: `FiveTwoComplexPentagon.fiveTwo_saddle_sum_rule`
and `fiveTwoSaddleSumRule_holds`, sorry-free, standard axioms. -/
theorem flatPentagonSum_eq_pi_sq_div_two_of_region {x₀ y : ℝ} {S : Set ℂ}
    (hS : IsOpen S) (hSc : IsPreconnected S) (hreg : ∀ w ∈ S, PentagonRegular (y : ℂ) w)
    (hx0 : 0 < x₀) (hx1 : x₀ < 1) (hy0 : 0 < y) (hy1 : y < 1)
    (hmem : ((x₀ : ℝ) : ℂ) ∈ S) {x : ℂ} (hx : x ∈ S) :
    flatPentagonSum (y : ℂ) x = ((Real.pi ^ 2 / 2 : ℝ) : ℂ) := by
  rw [flatPentagonSum_eq_of_region hS hSc hreg hmem hx,
    flatPentagonSum_ofReal hx0 hx1 hy0 hy1]

end QOU.QBeta.FiveTwoFlattenedPentagon
