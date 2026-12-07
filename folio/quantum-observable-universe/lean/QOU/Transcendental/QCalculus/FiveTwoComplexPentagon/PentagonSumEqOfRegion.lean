import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.HasDerivAtPentagonSumOfRegion

/-!
# `FiveTwoComplexPentagon`, step 16 of 43: `pentagonSum_eq_of_region`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T1 pentagonSum_eq_of_region
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo

/-- **The complex pentagon sum is constant on such a region.**

This is as far as the derivative argument reaches. What it still does not give is
a *region*: for the 5₂ saddle values `y₁, y₂` none is exhibited, and exhibiting
one is exactly where flattening — Neumann's `ker ν` — can obstruct. -/
theorem pentagonSum_eq_of_region {y : ℂ} {S : Set ℂ} (hS : IsOpen S)
    (hSc : IsPreconnected S) (hreg : ∀ w ∈ S, PentagonRegular y w)
    {x₀ x : ℂ} (hx₀ : x₀ ∈ S) (hx : x ∈ S)
    (b3 : defectThree y x₀ = 0) (b3' : defectThree' y x₀ = 0)
    (b4' : defectFour' y x₀ = 0) (b5 : defectFive y x₀ = 0)
    (b5' : defectFive' y x₀ = 0) :
    pentagonSum y x = pentagonSum y x₀ := by
  have hd : ∀ w ∈ S, HasDerivAt (pentagonSum y) 0 w := fun w hw =>
    hasDerivAt_pentagonSum_of_region hS hSc hreg hx₀ hw b3 b3' b4' b5 b5'
  exact hS.is_const_of_deriv_eq_zero hSc
    (fun w hw => (hd w hw).differentiableAt.differentiableWithinAt)
    (fun w hw => (hd w hw).deriv) hx hx₀

end QOU.QBeta.FiveTwoComplexPentagon
