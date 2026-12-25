/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Complex.HasPrimitives
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Integral.IntegralEqImproper

/-!
# `im_vertical_term`

Part of the proof of Johansson's Lemma 3.9: Hankel's integral for −2 < s < −1. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `im_vertical_term`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology
open scoped Nat

theorem im_vertical_term {c : ℝ} (hc : c ≠ 0) :
    (∫ θ in (0 : ℝ)..Real.pi, cexp (c * (θ * I)) * I).im = Real.sin (c * Real.pi) / c := by
  have h : ∫ θ in (0 : ℝ)..Real.pi, cexp (c * (θ * I)) * I =
      (cexp ((c * Real.pi : ℝ) * I) - 1) / (c : ℂ) := by
    have hc' : (c : ℂ) * I ≠ 0 := mul_ne_zero (by exact_mod_cast hc) I_ne_zero
    rw [intervalIntegral.integral_mul_const]
    have : ∀ θ : ℝ, cexp (c * (θ * I)) = cexp (c * I * θ) := fun θ => by congr 1; ring
    simp only [this]
    rw [integral_exp_mul_complex hc']
    have hI := I_ne_zero
    have hcc : (c : ℂ) ≠ 0 := by exact_mod_cast hc
    push_cast
    rw [mul_zero, Complex.exp_zero, show (c : ℂ) * I * Real.pi = c * Real.pi * I by ring]
    field_simp
  rw [h, Complex.div_ofReal_im, Complex.sub_im, Complex.exp_ofReal_mul_I_im, Complex.one_im,
    sub_zero]

end MathlibExt.BesselAiry
