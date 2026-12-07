import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.HasDerivAtPentagonSumOfReal

/-!
# `FiveTwoComplexPentagon`, step 7 of 45: `eq_zero_of_hasDerivAt_zero`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T3 eq_zero_of_hasDerivAt_zero
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo
theorem eq_zero_of_hasDerivAt_zero {f : ℂ → ℂ} {S : Set ℂ} (hS : IsOpen S)
    (hSc : IsPreconnected S) (hf : ∀ w ∈ S, HasDerivAt f 0 w)
    {x₀ x : ℂ} (hx₀ : x₀ ∈ S) (hx : x ∈ S) (h0 : f x₀ = 0) : f x = 0 := by
  have hd : DifferentiableOn ℂ f S := fun w hw => (hf w hw).differentiableAt.differentiableWithinAt
  have hz : Set.EqOn (deriv f) 0 S := fun w hw => (hf w hw).deriv
  rw [hS.is_const_of_deriv_eq_zero hSc hd hz hx hx₀, h0]

end QOU.QBeta.FiveTwoComplexPentagon
