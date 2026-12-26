import QOU.Transcendental.HyperbolicVolume.Degenerate.ConeSubsetLin
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# Degenerate ideal tetrahedra: `vol_idealTet_eq_zero_of_det`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Degenerate`.

Archimedean step: T3 `vol_idealTet_eq_zero_of_det`
-/

open MeasureTheory Set Complex QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- **A flat ideal tetrahedron has volume zero**: one whose four null vectors are linearly
dependent (coincident vertices, or four vertices on one circle). -/
theorem vol_idealTet_eq_zero_of_det {v : Fin 4 → Option ℂ} (h : det4 (liftB ∘ v) = 0) :
    H3.vol (idealTet v) = 0 := by
  obtain ⟨x, hx, hk⟩ := exists_lin_kill h
  refine measure_mono_null (fun p hp => ?_) (vol_lin_null hx)
  obtain ⟨μ, -, hμ⟩ := hp
  exact cone_subset_lin hk ⟨μ, hμ⟩

end QOU.HyperbolicVolume
