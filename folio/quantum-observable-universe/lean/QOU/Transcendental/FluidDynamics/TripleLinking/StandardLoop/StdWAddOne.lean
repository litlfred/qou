import QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop.Defs

/-!
# A path from `1` to `exp (-2π t i)` and the degree of the loop of rotations that it gives: `stdW_add_one`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.StandardLoop`.

Archimedean step: T2 `stdW_add_one`

-- Ref: [dgkmsv2009] §2 and §3.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma stdW_add_one (u t : ℝ) : stdW u (t + 1) = stdW u t := by
  have h : ∀ θ, rotIQ (θ + π) = -rotIQ θ := fun θ => by
    simp only [rotIQ, circ, cos_add_pi, sin_add_pi, neg_smul, neg_add]
  have h' : ∀ θ, rotIQ (θ - π) = -rotIQ θ := fun θ => by rw [← neg_eq_iff_eq_neg, ← h, sub_add_cancel]
  rw [stdW, show π * (t + 1) = π * t + π by ring, show -(π * t + π) = -(π * t) - π by ring, show 2 * π * (t + 1) = 2 * π * t + π + π by ring,
    show -(2 * π * t + π + π) = -(2 * π * t) - π - π by ring, h, h', h, h, h', h', stdW]
  simp only [neg_neg, neg_mul, mul_neg]

end QOU.TripleLinking
