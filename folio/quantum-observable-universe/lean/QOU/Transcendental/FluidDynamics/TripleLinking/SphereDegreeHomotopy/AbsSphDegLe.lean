import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy.VolumeCube

/-!
# The degree of maps into the 3-sphere is a homotopy invariant: `abs_sphDeg_le`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.SphereDegreeHomotopy`.

Archimedean step: T2 `abs_sphDeg_le`

-- Ref: [dgkmsv2009] §2 and §3; L. Pontryagin, *A classification of mappings of the three-dimensional complex into the two-dimensional sphere*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

namespace QOU.TripleLinking

lemma abs_sphDeg_le {f : E3 → ℍ[ℝ]} (h1 : ∀ x, ‖f x‖ = 1) {B : ℝ} (hB : ∀ i x, ‖pDer f i x‖ ≤ B) :
    |sphDeg f| ≤ (2 * π ^ 2)⁻¹ * B ^ 3 := by
  have b : ∀ i x, ‖logL f i x‖ ≤ B := fun i x => by rw [logL, norm_mul, norm_star, h1, one_mul]; exact hB i x
  have := norm_setIntegral_le_of_norm_le_const (μ := volume) (s := Icc (0 : E3) 1) (f := volPull f) (C := B ^ 3)
    (by rw [volume_cube]; exact ENNReal.one_lt_top) fun x _ => by
      have c0 := (norm_nonneg _).trans (b 0 x)
      refine (abs_vol3_le _ _ _).trans ((mul_le_mul (mul_le_mul (b 0 x) (b 1 x) (norm_nonneg _) c0) (b 2 x) (norm_nonneg _) (mul_nonneg c0 c0)).trans_eq (by ring))
  rw [Measure.real, volume_cube, ENNReal.toReal_one, mul_one] at this
  rw [sphDeg, abs_mul, abs_of_nonneg (by positivity)]
  exact mul_le_mul_of_nonneg_left this (by positivity)

end QOU.TripleLinking
