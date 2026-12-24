import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.PentagonSumSwap

/-!
# `FiveTwoComplexPentagon`, step 27 of 43: `hasDerivAt_pentagonSum_snd_of_region`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T3 hasDerivAt_pentagonSum_snd_of_region
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo

/-- Transport in `y`, for free from the symmetry. -/
theorem hasDerivAt_pentagonSum_snd_of_region {x : ℂ} {S : Set ℂ} (hS : IsOpen S)
    (hSc : IsPreconnected S) (hreg : ∀ w ∈ S, PentagonRegular x w)
    {y₀ y : ℂ} (hy₀ : y₀ ∈ S) (hy : y ∈ S)
    (b3 : defectThree x y₀ = 0) (b3' : defectThree' x y₀ = 0)
    (b4' : defectFour' x y₀ = 0) (b5 : defectFive x y₀ = 0)
    (b5' : defectFive' x y₀ = 0) :
    HasDerivAt (fun w : ℂ => pentagonSum w x) 0 y := by
  rw [pentagonSum_swap]
  exact hasDerivAt_pentagonSum_of_region hS hSc hreg hy₀ hy b3 b3' b4' b5 b5'

end QOU.QBeta.FiveTwoComplexPentagon
