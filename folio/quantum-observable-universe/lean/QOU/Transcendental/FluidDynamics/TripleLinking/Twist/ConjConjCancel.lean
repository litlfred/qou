import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.Defs

/-!
# Conjugation of maps of the 3-torus into the 2-sphere: `conj_conj_cancel`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Twist`.

Archimedean step: T2 `conj_conj_cancel`

-- Ref: L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*; [dgkmsv2009] §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

variable {D : (E3 → ℍ[ℝ]) → ℤ}

lemma conj_conj_cancel {w g : ℍ[ℝ]} (h : ‖w‖ = 1) : star w * (w * g * star w) * star (star w) = g := by
  rw [star_star]
  calc _ = (star w * w) * g * (star w * w) := by noncomm_ring
    _ = g := by rw [star_mul_self_of_norm h, one_mul, mul_one]

end QOU.TripleLinking
