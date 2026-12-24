import QOU.Transcendental.HyperbolicVolume.Cone.MemIdealTetInfty

set_option autoImplicit false

/-!
# Ideal tetrahedra as cones: `sq_norm_eq`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cone`.

Archimedean step: T3 `sq_norm_eq`
-/

open MeasureTheory Set Complex QOU.FluidDynamics

namespace QOU.HyperbolicVolume

theorem sq_norm_eq (w : ℂ) : ‖w‖ ^ 2 = w.re ^ 2 + w.im ^ 2 := by
  rw [Complex.sq_norm, Complex.normSq_apply]; ring

end QOU.HyperbolicVolume
