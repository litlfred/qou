import QOU.Transcendental.HyperbolicVolume.FourVertex.VolIdealTetInfty

set_option autoImplicit false

/-!
# Ideal tetrahedra with four finite vertices: `smul_eq_conj_inv`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.FourVertex`.

Archimedean step: T3 `smul_eq_conj_inv`
-/

open MeasureTheory Set Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof
open scoped Real

namespace QOU.HyperbolicVolume

theorem smul_eq_conj_inv {x : ℂ} (_hx : x ≠ 0) : (‖x‖ ^ 2)⁻¹ • x = ((starRingEnd ℂ) x)⁻¹ := by
  rw [Complex.inv_def, Complex.real_smul, Complex.conj_conj, Complex.normSq_conj,
    Complex.sq_norm, mul_comm]

end QOU.HyperbolicVolume
