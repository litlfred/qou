/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.HankelLine
import QOU.Transcendental.MathlibExt.SchlafliBessel.HasDerivAtLine
import QOU.Transcendental.MathlibExt.SchlafliBessel.HasSumOfEq
import QOU.Transcendental.MathlibExt.SchlafliBessel.HasSumUnit
import QOU.Transcendental.MathlibExt.SchlafliBessel.HasSumVertical
import QOU.Transcendental.MathlibExt.SchlafliBessel.ImVerticalTerm
import QOU.Transcendental.MathlibExt.SchlafliBessel.IntegrableOnEuler
import QOU.Transcendental.MathlibExt.SchlafliBessel.IntegralIoiOne

/-!
# `im_contour_hankel_of_mem_Ioo`

Part of the proof of Johansson's Lemma 3.9: Hankel's integral for −2 < s < −1. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `im_contour_hankel_of_mem_Ioo`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology
open scoped Nat

theorem im_contour_hankel_of_mem_Ioo {a s : ℝ} (ha : 0 < a) (hs : s ∈ Ioo (-2 : ℝ) (-1)) :
    (contour (hankel a s)).im = Real.pi * a ^ s / Real.Gamma (s + 1) := by
  have hsin : 0 < Real.sin (Real.pi * -s - Real.pi) := by
    refine Real.sin_pos_of_pos_of_lt_pi ?_ ?_ <;> nlinarith [Real.pi_pos, hs.1, hs.2]
  rw [Real.sin_sub_pi] at hsin
  have hsin' : Real.sin (Real.pi * -s) ≠ 0 := (neg_pos.1 hsin).ne
  -- the vertical part
  have h1 : (∫ θ in (0 : ℝ)..Real.pi, hankel a s (θ * I) * I).im =
      Real.sin (Real.pi * -s) * ∫ t in (0 : ℝ)..1, t ^ (-s - 1) * Real.exp (-(a * t)) := by
    refine (Complex.hasSum_im (hasSum_vertical a s)).unique ?_
    refine hasSum_of_eq ((hasSum_unit a hs.2).mul_left (Real.sin (Real.pi * -s))) fun k => ?_
    have hk : (k : ℝ) - s ≠ 0 := by
      have h1 := hs.2
      have h2 : (0 : ℝ) ≤ k := Nat.cast_nonneg k
      exact (by linarith : (0 : ℝ) < k - s).ne'
    have h := im_vertical_term hk
    push_cast at h
    rw [Complex.im_ofReal_mul, h]
    rw [show ((k : ℝ) - s) * Real.pi = Real.pi * -s + k * Real.pi by ring,
      Real.sin_add_nat_mul_pi]
    ring
  -- the horizontal part
  have h2 : (∫ x in Ioi (0 : ℝ), hankel a s (x + Real.pi * I)).im =
      Real.sin (Real.pi * -s) * ∫ t in Ioi (1 : ℝ), t ^ (-s - 1) * Real.exp (-(a * t)) := by
    simp only [hankel_line]
    rw [integral_mul_const, integral_complex_ofReal, integral_Ioi_one ha (by linarith [hs.2]),
      Complex.im_ofReal_mul]
    have : cexp (-(s * Real.pi) * I) = cexp ((Real.pi * -s : ℝ) * I) := by
      push_cast; congr 1; ring
    rw [this, Complex.exp_ofReal_mul_I_im, mul_comm]
  have h3 : (∫ t in (0 : ℝ)..1, t ^ (-s - 1) * Real.exp (-(a * t))) +
      ∫ t in Ioi (1 : ℝ), t ^ (-s - 1) * Real.exp (-(a * t)) = a ^ s * Real.Gamma (-s) := by
    have hi := integrableOn_euler ha (by linarith [hs.2] : s < 0)
    rw [intervalIntegral.integral_of_le zero_le_one, ← setIntegral_union Ioc_disjoint_Ioi_same
      measurableSet_Ioi (hi.mono_set Ioc_subset_Ioi_self)
      (hi.mono_set (Ioi_subset_Ioi zero_le_one)), Ioc_union_Ioi_eq_Ioi zero_le_one,
      Real.integral_rpow_mul_exp_neg_mul_Ioi (by linarith [hs.2]) ha, one_div,
      Real.inv_rpow ha.le, Real.rpow_neg ha.le, inv_inv]
  rw [contour, Complex.add_im, h1, h2, ← mul_add, h3]
  have hr := Real.Gamma_mul_Gamma_one_sub (-s)
  rw [show 1 - -s = s + 1 by ring] at hr
  have hG : Real.Gamma (s + 1) ≠ 0 := by
    intro h
    rw [h, mul_zero] at hr
    exact (div_ne_zero Real.pi_ne_zero hsin') hr.symm
  calc _ = a ^ s * (Real.sin (Real.pi * -s) * (Real.Gamma (-s) * Real.Gamma (s + 1)))
        / Real.Gamma (s + 1) := by rw [eq_div_iff hG]; ring
    _ = _ := by rw [hr, mul_div_cancel₀ _ hsin', mul_comm]

end MathlibExt.BesselAiry
