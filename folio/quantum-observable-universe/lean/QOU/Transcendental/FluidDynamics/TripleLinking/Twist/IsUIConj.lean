import QOU.Transcendental.FluidDynamics.TripleLinking.Twist.Defs

/-!
# Conjugation of maps of the 3-torus into the 2-sphere: `conj`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.Twist`.

Archimedean step: T2 `conj`

-- Ref: L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*; [dgkmsv2009] §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

/-- The conjugate of a unit imaginary quaternion. -/
lemma IsUI.conj {g w : ℍ[ℝ]} (h : IsUI g) (hw : ‖w‖ = 1) : IsUI (w * g * star w) := by
  have h1 : ‖w * g * star w‖ = 1 := by rw [norm_mul, norm_mul, norm_star, hw, h.unit]; norm_num
  refine ⟨?_, h1⟩
  have h2 := h.im
  simp only [IsIm] at h2 ⊢
  simp only [Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul, Quaternion.re_star, Quaternion.imI_star, Quaternion.imJ_star,
    Quaternion.imK_star, h2]
  ring

end QOU.TripleLinking
