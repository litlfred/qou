import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueS3S3.IsNKBlocks
import BraidKnotOctonion.SpecialUnitaryTwoConjugation

/-!
# Step 4 of 9: `hasMFDerivAt_of_linear`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueS3S3`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.hasMFDerivAt_of_linear`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped Manifold ContDiff Topology
open MathlibExt.DotCross MathlibExt.CrossSquare MathlibExt.LeftInvariantNK

/-- An endomorphism of the group `SU(2) × SU(2)` as a map of the manifold. -/
def onSpace (f : SS →* SS) : charted.Space → charted.Space := f

/-- A homomorphism of `SU(2) × SU(2)` that is linear in the chart has a constant differential. -/
theorem hasMFDerivAt_of_linear {f : SS →* SS} (hf : Continuous f) {A : E6 →L[ℝ] E6}
    (hA : ∀ v, pairChart (f (pairChart.symm v)) = A v) (x : charted.Space) :
    HasMFDerivAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) (onSpace f) x A := by
  refine ⟨hf.continuousAt, ?_⟩
  have e0 : extChartAt 𝓘(ℝ, E6) x x = 0 := charted.chartAt_self x
  rw [e0]
  refine (A.hasFDerivAt.congr_of_eventuallyEq
    (Filter.Eventually.of_forall fun v => ?_)).hasFDerivWithinAt
  change pairChart ((f x)⁻¹ * f ((chartAt E6 x).symm v)) = A v
  rw [charted.chartAt_symm_apply]
  have h : ∀ a : SS, pairChart ((f a)⁻¹ * f (a * pairChart.symm v)) = A v := fun a => by
    rw [map_mul, inv_mul_cancel_left, hA]
  exact h x

end QOU.Eightfold.ButruilleNK.SU2
