import QOU.Transcendental.MathlibExt.GeneralLinearCohomology
import QOU.Transcendental.MathlibExt.HermitianGrowth.ConvexBoundedEnd
import QOU.Transcendental.MathlibExt.HermitianGrowth.ConvexBoundedPi
import QOU.Transcendental.MathlibExt.HaarUnits
import QOU.Transcendental.MathlibExt.SiegelComparison

/-!
# The comparison theorem for groups of operators at the archimedean places, step 1 of 8: `convex_squares_of_starConvex`

The overview is in `QOU.Transcendental.MathlibExt.GeneralLinearComparison`.

Archimedean step: T3 `HermitianSquares.convex_squares_of_starConvex`
-/

namespace MathlibExt.HermitianSquares

open Set SmoothForms

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [StarRing A]
  [StarModule ℝ A] [ContinuousStar A]

/-- The cone is convex if it is star-shaped around `1`. -/
theorem convex_squares_of_starConvex (h : StarConvex ℝ 1 (squares A)) : Convex ℝ (squares A) := by
  rintro x ⟨g, hg⟩ y hy a b ha hb hab
  have hx : x = (action A).act g 1 := Subtype.ext (hg.trans (sandwich_one (g : A)).symm)
  have h₁ := (action A).mapsTo g (h ((action A).mapsTo g⁻¹ hy) ha hb hab)
  have h₂ : (action A).act g (a • (1 : Herm A) + b • (action A).act g⁻¹ y) = a • x + b • y := by
    have h₃ : (action A).act g ((action A).act g⁻¹ y) = y := by
      rw [← (action A).mul_act _ _ _ hy, mul_inv_cancel, (action A).one_act _ hy]
    conv_rhs => rw [hx, ← h₃]
    change sandwich (g : A) (star (g : A)) _ = _
    rw [map_add, map_smul, map_smul]
    rfl
  exact h₂ ▸ h₁

end MathlibExt.HermitianSquares
