import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.HasDerivAtDefectFivePrime

/-!
# `FiveTwoComplexPentagon`, step 15 of 43: `hasDerivAt_pentagonSum_of_region`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T3 hasDerivAt_pentagonSum_of_region
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo

/-! #### The payoff: a regular region reaching a base point -/

/-- **The pentagon's derivative vanishes throughout a regular region that reaches
a point where the branch conditions hold.**

No branch condition is assumed at `x` itself — only at the base point `x₀`, and
they are *transported* by `eq_zero_of_hasDerivAt_zero`. This is what the phrase
"continue the branch conditions" reduces to. -/
theorem hasDerivAt_pentagonSum_of_region {y : ℂ} {S : Set ℂ} (hS : IsOpen S)
    (hSc : IsPreconnected S) (hreg : ∀ w ∈ S, PentagonRegular y w)
    {x₀ x : ℂ} (hx₀ : x₀ ∈ S) (hx : x ∈ S)
    (b3 : defectThree y x₀ = 0) (b3' : defectThree' y x₀ = 0)
    (b4' : defectFour' y x₀ = 0) (b5 : defectFive y x₀ = 0)
    (b5' : defectFive' y x₀ = 0) :
    HasDerivAt (pentagonSum y) 0 x := by
  have e3 := eq_zero_of_hasDerivAt_zero hS hSc
    (fun w hw => hasDerivAt_defectThree (hreg w hw)) hx₀ hx b3
  have e3' := eq_zero_of_hasDerivAt_zero hS hSc
    (fun w hw => hasDerivAt_defectThree' (hreg w hw)) hx₀ hx b3'
  have e4' := eq_zero_of_hasDerivAt_zero hS hSc
    (fun w hw => hasDerivAt_defectFour' (hreg w hw)) hx₀ hx b4'
  have e5 := eq_zero_of_hasDerivAt_zero hS hSc
    (fun w hw => hasDerivAt_defectFive (hreg w hw)) hx₀ hx b5
  have e5' := eq_zero_of_hasDerivAt_zero hS hSc
    (fun w hw => hasDerivAt_defectFive' (hreg w hw)) hx₀ hx b5'
  unfold defectThree at e3
  unfold defectThree' at e3'
  unfold defectFour' at e4'
  unfold defectFive at e5
  unfold defectFive' at e5'
  obtain ⟨h1, h3, h4, h5⟩ := hreg x hx
  exact hasDerivAt_pentagonSum h1 (ne_zero_of_mem_rogersDomain h4) h3 h4 h5
    (by linear_combination e3) (by linear_combination e3') (by linear_combination e4')
    (by linear_combination e5) (by linear_combination e5')

end QOU.QBeta.FiveTwoComplexPentagon
