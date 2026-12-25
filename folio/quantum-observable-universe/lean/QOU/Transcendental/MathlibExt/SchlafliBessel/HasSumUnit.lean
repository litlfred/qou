/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.HasSumOfEq

/-!
# `hasSum_unit`

Part of the proof of Johansson's Lemma 3.9: Hankel's integral for −2 < s < −1. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `hasSum_unit`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology
open scoped Nat

/-- The unit interval part of Euler's integral, as a series. -/
theorem hasSum_unit (a : ℝ) {s : ℝ} (hs : s < -1) :
    HasSum (fun k : ℕ => (-1) ^ k * (a ^ k / k !) * (1 / (k - s)))
      (∫ t in (0 : ℝ)..1, t ^ (-s - 1) * Real.exp (-(a * t))) := by
  have hs' : 0 < -s - 1 := by linarith
  have h := intervalIntegral.hasSum_integral_of_dominated_convergence (μ := volume)
    (a := (0 : ℝ)) (b := 1)
    (F := fun (k : ℕ) (t : ℝ) => (-1) ^ k * (a ^ k / k !) * t ^ ((k : ℝ) + (-s - 1)))
    (f := fun t : ℝ => t ^ (-s - 1) * Real.exp (-(a * t))) (fun k _ => |a| ^ k / k !)
    (fun k => by
      refine Continuous.aestronglyMeasurable ?_
      exact continuous_const.mul (Real.continuous_rpow_const (by positivity)))
    (fun k => Eventually.of_forall fun t ht => by
      rw [uIoc_of_le zero_le_one] at ht
      have h1 : ‖t ^ ((k : ℝ) + (-s - 1))‖ ≤ 1 := by
        rw [Real.norm_eq_abs, abs_of_nonneg (Real.rpow_nonneg ht.1.le _)]
        exact Real.rpow_le_one ht.1.le ht.2 (by positivity)
      rw [norm_mul, norm_mul, norm_pow, norm_neg, norm_one, one_pow, one_mul, norm_div, norm_pow,
        Real.norm_eq_abs, Real.norm_natCast]
      exact mul_le_of_le_one_right (by positivity) h1)
    (Eventually.of_forall fun _ _ => Real.summable_pow_div_factorial |a|)
    (by simp)
    (Eventually.of_forall fun t ht => by
      rw [uIoc_of_le zero_le_one] at ht
      have h := (NormedSpace.expSeries_div_hasSum_exp (𝕂 := ℝ) (-(a * t))).mul_left (t ^ (-s - 1))
      rw [← Real.exp_eq_exp_ℝ] at h
      refine hasSum_of_eq h fun k => ?_
      simp only
      rw [Real.rpow_add ht.1, Real.rpow_natCast, neg_pow, mul_pow]
      ring)
  refine hasSum_of_eq h fun k => ?_
  have hk : (0 : ℝ) < k + (-s - 1) + 1 := by positivity
  rw [intervalIntegral.integral_const_mul, integral_rpow (Or.inl (by linarith)), Real.one_rpow,
    Real.zero_rpow hk.ne', sub_zero]
  congr 2
  ring

end MathlibExt.BesselAiry
