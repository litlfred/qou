import QOU.Transcendental.HyperbolicVolume.Invariance.LinHSymmPrime
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# Similarities of H³ preserve volume: `vol_image_linH`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Invariance`.

Archimedean step: T3 `vol_image_linH`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

/-- **`(z, t) ↦ (A z, s t)` preserves the volume of every set when `|det A| = s²`.** -/
theorem vol_image_linH (A : ℂ ≃ₗ[ℝ] ℂ) {s : ℝ} (hs : 0 < s)
    (hA : |LinearMap.det (A : ℂ →ₗ[ℝ] ℂ)| = s ^ 2) (S : Set H3) :
    H3.vol (linH A hs '' S) = H3.vol S := by
  have hmeas : ∀ (A : ℂ ≃ₗ[ℝ] ℂ) {s : ℝ} (hs : 0 < s), Measurable (linH A hs) := fun A s hs => by
    refine H3.isOpenEmbedding_coords.measurableEmbedding.measurable_comp_iff.1 ?_
    rw [show H3.coords ∘ linH A hs = linL A hs ∘ H3.coords from funext fun _ => rfl]
    exact (LinearMap.continuous_of_finiteDimensional
      (linL A hs : (ℂ × ℝ) →ₗ[ℝ] (ℂ × ℝ))).measurable.comp
      H3.isOpenEmbedding_coords.measurableEmbedding.measurable
  exact vol_image_of_inverse (linH_symm A hs) (linH_symm' A hs) (hmeas A hs)
    (hmeas _ _) (fun _ hS => vol_image_linH_of_measurable A hs hA hS) S

end QOU.HyperbolicVolume
