import QOU.Transcendental.MassTheory.IdealGluingQuotient.VolPreimageVecHomeoEq

/-!
# The space of an ideal gluing: `vol_preimage_vecHomeo`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MassTheory.IdealGluingQuotient`.

Archimedean step: T3 `vol_preimage_vecHomeo`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics QOU.Core.QuaternionPoincare QOU.Core.DevelopedTets QOU.Core.GeodesicHermitianMobius
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.IdealPoincareGlobalStep QOU.Core.UnitSphereInversion

namespace QOU.HyperbolicVolume

/-- The volume `dz dt / t³` of `H³` on `ℂ × ℝ` is at most the volume `dx dy dz / z³` on `ℝ³`, for a set that may leave the
half-space. -/
theorem vol_preimage_vecHomeo {A : Set (Fin 3 → ℝ)} (hA : MeasurableSet A) :
    H3.vol ((fun p => (vecHomeo p).1) ⁻¹' A) ≤ hypVolume A := by
  have hu : MeasurableSet (upperHalf (R := ℝ)) := measurableSet_lt measurable_const (measurable_pi_apply 2)
  have e : (fun p => (vecHomeo p).1) ⁻¹' A = (fun p => (vecHomeo p).1) ⁻¹' (A ∩ upperHalf) := by
    ext p
    exact ⟨fun h => ⟨h, (vecHomeo p).2⟩, fun h => h.1⟩
  rw [e, vol_preimage_vecHomeo_eq (hA.inter hu) inter_subset_right]
  exact measure_mono inter_subset_left

end QOU.HyperbolicVolume
