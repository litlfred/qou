import QOU.Transcendental.HyperbolicVolume.Isometry.VolImageConjH

/-!
# The isometries of H³: `vol_image_isometry`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.Isometry`.

Archimedean step: T3 `vol_image_isometry`
-/

set_option autoImplicit false

open MeasureTheory Set
open scoped ComplexConjugate
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- Isometries of `H³` preserve volume. -/
theorem vol_image_isometry {φ : H3 → H3} (hφ : Isometry φ) (S : Set H3) : H3.vol (φ '' S) = H3.vol S := by
  obtain ⟨g, h | h⟩ := isometry_classification hφ
  · rw [funext h]; exact vol_image_smulH g S
  · rw [show φ = smulH g ∘ conjH from funext h, image_comp, vol_image_smulH, vol_image_conjH]

end QOU.HyperbolicVolume
