import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.DefectsEqZeroOfReal

/-!
# `FiveTwoComplexPentagon`, step 18 of 43: `pentagonSum_eq_of_region_of_real`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T3 pentagonSum_eq_of_region_of_real
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo

/-- **The statement the 5₂ lane actually wants, with its one remaining input
named.** Give an open connected set of `x` on which the pentagon stays regular
and which contains a real point of `(0,1)`, and the complex five-term sum is
constant on it — equal to the value it has on the real square, where the real
five-term identity already pins it.

The hypothesis `hreg` was the whole difficulty when this was written. It is
discharged below: `pentagonRegular_of_mem_rogersDomain` supplies the regularity
and `isPreconnected_rogersDomain` the connectedness, so `rogersDomain` **is**
such a set — which is what turns this conditional statement into the
unconditional `pentagonSum_eq_pi_sq_div_two`.

**The 5₂ sum rule is PROVED**:
`QOU.QBeta.FiveTwoComplexPentagon.fiveTwo_saddle_sum_rule`
and `fiveTwoSaddleSumRule_holds`, sorry-free, standard axioms. -/
theorem pentagonSum_eq_of_region_of_real {x₀ y : ℝ} {S : Set ℂ} (hS : IsOpen S)
    (hSc : IsPreconnected S) (hreg : ∀ w ∈ S, PentagonRegular (y : ℂ) w)
    (hx0 : 0 < x₀) (hx1 : x₀ < 1) (hy0 : 0 < y) (hy1 : y < 1)
    (hmem : ((x₀ : ℝ) : ℂ) ∈ S) {x : ℂ} (hx : x ∈ S) :
    pentagonSum (y : ℂ) x = pentagonSum (y : ℂ) ((x₀ : ℝ) : ℂ) := by
  obtain ⟨b3, b3', b4', b5, b5'⟩ := defects_eq_zero_of_real hx0 hx1 hy0 hy1
  exact pentagonSum_eq_of_region hS hSc hreg hmem hx b3 b3' b4' b5 b5'

end QOU.QBeta.FiveTwoComplexPentagon
