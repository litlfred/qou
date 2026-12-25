/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.ContourHankelRec
import QOU.Transcendental.MathlibExt.SchlafliBessel.HankelLine
import QOU.Transcendental.MathlibExt.SchlafliBessel.HasDerivAtLine
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta

/-!
# `im_contour_hankel_step`

Part of the proof of Johansson's Lemma 3.9: Hankel's integral for 1/Γ. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `im_contour_hankel_step`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology
open scoped Nat

theorem im_contour_hankel_step {a s : ℝ} (ha : 0 < a) (hs : s ≠ 0)
    (h : (contour (hankel a (s - 1))).im = Real.pi * a ^ (s - 1) / Real.Gamma (s - 1 + 1)) :
    (contour (hankel a s)).im = Real.pi * a ^ s / Real.Gamma (s + 1) := by
  have h1 := congrArg Complex.im (contour_hankel_rec ha s)
  rw [Complex.sub_im, Complex.im_ofReal_mul, Complex.im_ofReal_mul, Complex.neg_im,
    Complex.ofReal_im, neg_zero, h, sub_add_cancel] at h1
  rw [Real.Gamma_add_one hs]
  have h2 : a * a ^ (s - 1) = a ^ s := by
    rw [mul_comm, ← Real.rpow_add_one ha.ne', sub_add_cancel]
  have h3 : a * (Real.pi * a ^ (s - 1) / Real.Gamma s) = Real.pi * a ^ s / Real.Gamma s := by
    rw [← h2]; ring
  rw [h3] at h1
  rw [mul_comm s, ← div_div, eq_div_iff hs]
  linarith

end MathlibExt.BesselAiry
