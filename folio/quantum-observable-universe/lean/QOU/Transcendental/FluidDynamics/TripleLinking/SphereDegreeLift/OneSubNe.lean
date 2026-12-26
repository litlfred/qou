import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeLift.Defs

/-!
# Homotopies of maps into the 2-sphere lift to the 3-sphere: `one_sub_ne`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeLift`.

Archimedean step: T2 `one_sub_ne`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma one_sub_ne {u v : ℍ[ℝ]} (hv : v * v = -1) (h1 : ‖u‖ = 1) (h : ‖u - v‖ ≤ 1) : 1 - v * u ≠ 0 := fun e => by
  have e1 : v * u = 1 := (sub_eq_zero.1 e).symm
  have e2 : v = -u := by
    calc v = v * (v * u) := by rw [e1, mul_one]
      _ = -u := by rw [← mul_assoc, hv, neg_one_mul]
  rw [e2, sub_neg_eq_add, ← two_smul ℝ u, norm_smul, h1] at h
  norm_num at h

end QOU.TripleLinking
