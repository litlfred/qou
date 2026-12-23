import QOU.Transcendental.HyperbolicVolume.Invariance.VolImageLinHOfMeasurable

set_option autoImplicit false

/-!
# Similarities of H³ preserve volume: `linH_symm`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Invariance`.

Archimedean step: T3 `linH_symm`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

theorem linH_symm (A : ℂ ≃ₗ[ℝ] ℂ) {s : ℝ} (hs : 0 < s) (p : H3) :
    linH A.symm (inv_pos.2 hs) (linH A hs p) = p := by
  ext
  · simp [linH]
  · simp [linH, ← mul_assoc, inv_mul_cancel₀ hs.ne']

end QOU.HyperbolicVolume
