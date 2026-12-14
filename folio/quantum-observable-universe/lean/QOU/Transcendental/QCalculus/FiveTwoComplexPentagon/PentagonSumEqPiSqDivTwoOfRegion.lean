import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.PentagonSumOfReal

/-!
# `FiveTwoComplexPentagon`, step 24 of 43: `pentagonSum_eq_pi_sq_div_two_of_region`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T3 pentagonSum_eq_pi_sq_div_two_of_region
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
section Constant
open _root_.QPochhammer FiveTwoRogersReflection FiveTwoAbelFiveTerm

/-- **A complex five-term identity — conditional on the region.**

On any open connected set `S` of `x` that stays `PentagonRegular` for a real
`y ∈ (0,1)` and contains a real point of `(0,1)`,

    L(x) + L(y) + L((1−x)/(1−xy)) + L(1−xy) + L((1−y)/(1−xy)) = π²/2

for the complex Rogers dilogarithm `L = cRogersL`, at **every** point of `S` —
including points where nothing is real.

⚠ The hypothesis `hreg` is the entire remaining difficulty, and it is not a
technicality: a regular region reaching the real square *forces* the naive log
expansions, so where the flattening is non-trivial no such region can exist.
That is the obstruction and the missing region seen twice.

**The 5₂ sum rule is PROVED**: `FiveTwoComplexPentagon.fiveTwo_saddle_sum_rule`
and `fiveTwoSaddleSumRule_holds`, sorry-free, standard axioms. -/
theorem pentagonSum_eq_pi_sq_div_two_of_region {x₀ y : ℝ} {S : Set ℂ} (hS : IsOpen S)
    (hSc : IsPreconnected S) (hreg : ∀ w ∈ S, PentagonRegular (y : ℂ) w)
    (hx0 : 0 < x₀) (hx1 : x₀ < 1) (hy0 : 0 < y) (hy1 : y < 1)
    (hmem : ((x₀ : ℝ) : ℂ) ∈ S) {x : ℂ} (hx : x ∈ S) :
    pentagonSum (y : ℂ) x = ((Real.pi ^ 2 / 2 : ℝ) : ℂ) := by
  rw [pentagonSum_eq_of_region_of_real hS hSc hreg hx0 hx1 hy0 hy1 hmem hx,
    pentagonSum_ofReal hx0 hx1 hy0 hy1]

end Constant

end QOU.QBeta.FiveTwoComplexPentagon
