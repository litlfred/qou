import QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule.CenteringConstantUnique

/-!
# `FiveTwoSaddleSumRule`, step 5 of 6: `V_two_of_sum_rule`

Split from `QOU.Transcendental.MathlibExt.FiveTwoSaddleSumRule` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoSaddleSumRule.lean`.

Archimedean step: T1 V_two_of_sum_rule
-/

namespace FiveTwo
open Complex

/-- **`V₃` is determined by `V₁`.**

With `V₂ = conj V₁` (hence equal real parts), the sum rule forces
`V₃ = −2·V₁ − 3π²/2`. Consequently `V₃` never needs to be carried as an
independent numerical literal — which is what let the corpus keep a wrong
one (`−2.7580990292`) unnoticed for months. -/
theorem V_two_of_sum_rule (V : Fin 3 → ℝ)
    (hsum : ∑ j, V j = -3 * (Real.pi ^ 2 / 2)) (hconj : V 1 = V 0) :
    V 2 = -2 * V 0 - 3 * (Real.pi ^ 2 / 2) := by
  simp only [Fin.sum_univ_three] at hsum
  linarith

end FiveTwo
