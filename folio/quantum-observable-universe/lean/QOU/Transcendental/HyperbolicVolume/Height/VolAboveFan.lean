import QOU.Transcendental.HyperbolicVolume.Height.FanTriSubsetClosedBall
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# The height integral over a fan: `vol_above_fan`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Height`.

Archimedean step: T3 `vol_above_fan`
-/

open MeasureTheory Set
open scoped Real

namespace QOU.HyperbolicVolume
open QOU.FluidDynamics

/-- **The fan volume.** Above the image of the fan triangle under `u ↦ o + c u` (apex at the
centre `o` of the hemisphere of radius `|c|`, base vertices `o + c e^{±iθ}` on its boundary
circle), the hyperbolic volume is `Л(θ) = Cl₂(2θ)/2`. -/
theorem vol_above_fan (o c : ℂ) (hc : c ≠ 0) {θ : ℝ} (h0 : 0 < θ) (hθ : θ < π / 2) :
    H3.vol (above o ‖c‖ ((fun u => o + c * u) '' fanTri θ))
      = ENNReal.ofReal (ClausenFunctionMathlibFiller.Cl_2 (2 * θ) / 2) := by
  let h : ℂ ≃ₜ ℂ := (Homeomorph.mulLeft₀ c hc).trans (Homeomorph.addLeft o)
  have hfun : (h : ℂ → ℂ) = fun u => o + c * u := rfl
  have hmeas : MeasurableSet ((fun u => o + c * u) '' fanTri θ) := by
    rw [← hfun]; exact h.measurableEmbedding.measurableSet_image.mpr (measurableSet_fanTri θ)
  have hsub : (fun u => o + c * u) '' fanTri θ ⊆ Metric.closedBall o ‖c‖ := by
    rintro _ ⟨u, hu, rfl⟩
    have := fanTri_subset_closedBall h0 hθ hu
    rw [Metric.mem_closedBall, dist_zero_right] at this
    rw [Metric.mem_closedBall, dist_eq_norm, add_sub_cancel_left, norm_mul]
    exact mul_le_of_le_one_right (norm_nonneg c) this
  rw [vol_above' hmeas hsub, lintegral_image_affine o c hc (measurableSet_fanTri θ)]
  simp only [normSq_mul_heightDensity o c _ hc]
  exact lintegral_fanTri h0 hθ

end QOU.HyperbolicVolume
