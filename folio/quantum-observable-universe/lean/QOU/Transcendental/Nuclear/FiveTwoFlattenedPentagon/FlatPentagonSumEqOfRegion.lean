import QOU.Transcendental.Nuclear.FiveTwoFlattenedPentagon.HasDerivAtFlatPentagonSum

/-!
# `FiveTwoFlattenedPentagon`, step 4 of 11: `flatPentagonSum_eq_of_region`

Split from `QOU.Transcendental.Nuclear.FiveTwoFlattenedPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoFlattenedPentagon.lean`.

Archimedean step: T1 flatPentagonSum_eq_of_region
-/

namespace QOU.QBeta.FiveTwoFlattenedPentagon
open QOU.MathlibExt _root_.FiveTwo QOU.QBeta.FiveTwoComplexPentagon

/-- The flattened pentagon is constant on any open connected region of regular
points. **No branch condition anywhere** — contrast
`FiveTwoComplexPentagon.pentagonSum_eq_of_region`, which needed five at the base
point. -/
theorem flatPentagonSum_eq_of_region {y : ℂ} {S : Set ℂ} (hS : IsOpen S)
    (hSc : IsPreconnected S) (hreg : ∀ w ∈ S, PentagonRegular y w)
    {x₀ x : ℂ} (hx₀ : x₀ ∈ S) (hx : x ∈ S) :
    flatPentagonSum y x = flatPentagonSum y x₀ := by
  have hd : ∀ w ∈ S, HasDerivAt (flatPentagonSum y) 0 w := fun w hw =>
    hasDerivAt_flatPentagonSum (hreg w hw)
  exact hS.is_const_of_deriv_eq_zero hSc
    (fun w hw => (hd w hw).differentiableAt.differentiableWithinAt)
    (fun w hw => (hd w hw).deriv) hx hx₀

end QOU.QBeta.FiveTwoFlattenedPentagon
