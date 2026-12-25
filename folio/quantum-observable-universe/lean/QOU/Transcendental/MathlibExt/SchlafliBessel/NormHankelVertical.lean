/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.HankelLine
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import QOU.Transcendental.MathlibExt.BesselAiryReal.BesselJHasSum

/-!
# `norm_hankel_vertical`

Part of the proof of Johansson's Lemma 3.9: Schläfli's integral. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `norm_hankel_vertical`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology
open scoped Nat

theorem norm_hankel_vertical {a : ℝ} (ha : 0 ≤ a) (s θ : ℝ) :
    ‖hankel a s (θ * I)‖ ≤ Real.exp a := by
  rw [hankel, Complex.norm_exp, Real.exp_le_exp]
  have h : ((a : ℂ) * cexp (θ * I) - s * (θ * I)).re = a * Real.cos θ := by
    rw [Complex.sub_re, Complex.re_ofReal_mul, Complex.exp_ofReal_mul_I_re, Complex.re_ofReal_mul]
    simp
  rw [h]
  exact mul_le_of_le_one_right ha (Real.cos_le_one θ)

end MathlibExt.BesselAiry
