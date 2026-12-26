import QOU.Transcendental.HyperbolicVolume.Inversion.ToE3Apply

set_option autoImplicit false

/-!
# The inversion of H³: `norm_toE3_sq`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Inversion`.

Archimedean step: T3 `norm_toE3_sq`
-/

open MeasureTheory Set

namespace QOU.HyperbolicVolume

theorem norm_toE3_sq (p : ℂ × ℝ) : ‖toE3 p‖ ^ 2 = ‖p.1‖ ^ 2 + p.2 ^ 2 := by
  rw [EuclideanSpace.norm_eq, Real.sq_sqrt (by positivity), Fin.sum_univ_three]
  simp [Complex.sq_norm, Complex.normSq_apply]; ring

end QOU.HyperbolicVolume
