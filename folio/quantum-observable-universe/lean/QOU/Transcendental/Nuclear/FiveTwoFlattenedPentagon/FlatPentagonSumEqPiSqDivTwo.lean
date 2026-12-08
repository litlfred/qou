import QOU.Transcendental.Nuclear.FiveTwoFlattenedPentagon.FlatPentagonSumEqPiSqDivTwoOfRegion

/-!
# `FiveTwoFlattenedPentagon`, step 8 of 11: `flatPentagonSum_eq_pi_sq_div_two`

Split from `QOU.Transcendental.Nuclear.FiveTwoFlattenedPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoFlattenedPentagon.lean`.

Archimedean step: T3 flatPentagonSum_eq_pi_sq_div_two
-/

namespace QOU.QBeta.FiveTwoFlattenedPentagon
open QOU.MathlibExt _root_.FiveTwo QOU.QBeta.FiveTwoComplexPentagon

/-- The unconditional one-variable case, flattened: for real `a ∈ (0,1)` and any
`w` off both cuts. Here it coincides with
`FiveTwoComplexPentagon.pentagonSum_eq_pi_sq_div_two`, since the branch
conditions happen to hold; the flattened statement is the one that survives when
they do not. -/
theorem flatPentagonSum_eq_pi_sq_div_two {a : ℝ} (h0 : 0 < a) (h1 : a < 1)
    {w : ℂ} (hw : w ∈ rogersDomain) :
    flatPentagonSum (a : ℂ) w = ((Real.pi ^ 2 / 2 : ℝ) : ℂ) :=
  flatPentagonSum_eq_pi_sq_div_two_of_region isOpen_rogersDomain isPreconnected_rogersDomain
    (fun _ hv => pentagonRegular_of_mem_rogersDomain h0 h1 hv) h0 h1 h0 h1
    (ofReal_mem_rogersDomain h0 h1) hw

end QOU.QBeta.FiveTwoFlattenedPentagon
