/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.HankelLine
import QOU.Transcendental.MathlibExt.SchlafliBessel.HasDerivAtLine
import QOU.Transcendental.MathlibExt.SchlafliBessel.HasSumOfEq
import QOU.Transcendental.MathlibExt.SchlafliBessel.HasSumVertical
import QOU.Transcendental.MathlibExt.SchlafliBessel.ImVerticalTerm

/-!
# `im_contour_hankel_zero`

Part of the proof of Johansson's Lemma 3.9: Hankel's integral for 1/Γ. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `im_contour_hankel_zero`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology
open scoped Nat

theorem im_contour_hankel_zero (a : ℝ) : (contour (hankel a 0)).im = Real.pi := by
  have h1 : (∫ θ in (0 : ℝ)..Real.pi, hankel a 0 (θ * I) * I).im = Real.pi := by
    refine (Complex.hasSum_im (hasSum_vertical a 0)).unique ?_
    have h := hasSum_ite_eq (0 : ℕ) Real.pi
    refine hasSum_of_eq h fun k => ?_
    rw [Complex.im_ofReal_mul]
    split_ifs with hk
    · subst hk; simp
    · have h := im_vertical_term (c := (k : ℝ)) (by exact_mod_cast hk)
      rw [Real.sin_nat_mul_pi, zero_div] at h
      simp only [Complex.ofReal_zero, sub_zero]
      push_cast at h
      rw [h, mul_zero]
  have h2 : (∫ x in Ioi (0 : ℝ), hankel a 0 (x + Real.pi * I)).im = 0 := by
    simp only [hankel_line]
    rw [integral_mul_const, integral_complex_ofReal, Complex.im_ofReal_mul]
    simp
  rw [contour, Complex.add_im, h1, h2, add_zero]

end MathlibExt.BesselAiry
