import QOU.Transcendental.HyperbolicVolume.Degenerate.VolIdealTetEqZeroOfDet
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# Degenerate ideal tetrahedra: `vol_idealTet_eq_zero_of_not_injective`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Degenerate`.

Archimedean step: T3 `vol_idealTet_eq_zero_of_not_injective`
-/

open MeasureTheory Set Complex QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- **An ideal tetrahedron with two coincident vertices has volume zero.** -/
theorem vol_idealTet_eq_zero_of_not_injective {v : Fin 4 → Option ℂ}
    (h : ¬ Function.Injective v) : H3.vol (idealTet v) = 0 := by
  simp only [Function.Injective, not_forall] at h
  obtain ⟨i, j, hij, hne⟩ := h
  exact vol_idealTet_eq_zero_of_det (det4.map_eq_zero_of_eq (liftB ∘ v) (by simp [hij]) hne)

end QOU.HyperbolicVolume
