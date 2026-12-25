import QOU.Transcendental.HyperbolicVolume.Height.MeasurableSetAbove
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# The height integral over a fan: `vol_above_sphere`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Height`.

Archimedean step: T3 `vol_above_sphere`
-/

open MeasureTheory Set
open scoped Real

namespace QOU.HyperbolicVolume
open QOU.FluidDynamics

/-- The region above a set of the boundary circle is null. -/
theorem vol_above_sphere (o : ℂ) (R : ℝ) {S : Set ℂ} (hS : S ⊆ Metric.sphere o R) :
    H3.vol (above o R S) = 0 := by
  apply measure_mono_null (t := H3.coords ⁻¹' (Metric.sphere o R ×ˢ univ))
  · intro p hp; exact ⟨hS hp.1, trivial⟩
  rw [H3.vol, H3.isOpenEmbedding_coords.measurableEmbedding.comap_apply]
  apply measure_mono_null (image_preimage_subset _ _)
  rw [H3.coordVol]
  apply withDensity_absolutelyContinuous
  rw [Measure.prod_prod, Measure.addHaar_sphere, zero_mul]

end QOU.HyperbolicVolume
