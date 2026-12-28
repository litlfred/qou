import QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueS3S3.HasMFDerivAtOfLinear

/-!
# Step 5 of 9: `contMDiff_of_linear`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleUniqueS3S3`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.SU2.contMDiff_of_linear`
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open scoped Manifold ContDiff Topology
open MathlibExt.DotCross MathlibExt.CrossSquare MathlibExt.LeftInvariantNK

theorem contMDiff_of_linear {f : SS →* SS} (hf : Continuous f) {A : E6 →L[ℝ] E6}
    (hA : ∀ v, pairChart (f (pairChart.symm v)) = A v) :
    ContMDiff 𝓘(ℝ, E6) 𝓘(ℝ, E6) ∞ (onSpace f) := fun x => by
  rw [contMDiffAt_iff]
  refine ⟨hf.continuousAt, ?_⟩
  have e0 : extChartAt 𝓘(ℝ, E6) x x = 0 := charted.chartAt_self x
  rw [e0]
  refine (A.contDiff.contDiffAt.congr_of_eventuallyEq
    (Filter.Eventually.of_forall fun v => ?_)).contDiffWithinAt
  change pairChart ((f x)⁻¹ * f ((chartAt E6 x).symm v)) = A v
  rw [charted.chartAt_symm_apply]
  have h : ∀ a : SS, pairChart ((f a)⁻¹ * f (a * pairChart.symm v)) = A v := fun a => by
    rw [map_mul, inv_mul_cancel_left, hA]
  exact h x

end QOU.Eightfold.ButruilleNK.SU2
