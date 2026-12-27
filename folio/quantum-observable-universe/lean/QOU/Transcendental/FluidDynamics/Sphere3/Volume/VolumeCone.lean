import QOU.Transcendental.FluidDynamics.Sphere3.Volume.VolumeConeE0

/-!
# The volume of a ball in the 3-sphere: `volume_cone`

Part of `QOU.Transcendental.FluidDynamics.Sphere3.Volume`.

Archimedean step: T3 `volume_cone`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*, §13.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open scoped Pointwise

namespace QOU.FluidDynamics.S3

local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-- **The volume of the cone** of angle `R` about any unit vector. -/
theorem volume_cone {p : E4} (hp : ‖p‖ = 1) {R : ℝ} (hR : 0 < R) (hRπ : R ≤ π) :
    volume (cone p R) = ENNReal.ofReal (π / 2 * (R - sin R * cos R)) := by
  let A : E4 ≃ₗᵢ[ℝ] E4 := Submodule.reflection (ℝ ∙ (p - e0))ᗮ
  have hA : A p = e0 := Submodule.reflection_sub (by rw [hp]; simp [e0])
  have h1 : A ⁻¹' cone e0 R = cone p R := by
    ext x
    change (0 < ‖A x‖ ∧ ‖A x‖ < 1 ∧ cos R * ‖A x‖ < ⟪e0, A x⟫) ↔ _
    rw [A.norm_map, ← hA, A.inner_map_map]; rfl
  rw [← h1, A.measurePreserving.measure_preimage (measurableSet_cone _ _).nullMeasurableSet,
    ← volume_cone_e0 hR hRπ, Measure.real, ENNReal.ofReal_toReal (volume_cone_lt_top _ _).ne]

end QOU.FluidDynamics.S3
