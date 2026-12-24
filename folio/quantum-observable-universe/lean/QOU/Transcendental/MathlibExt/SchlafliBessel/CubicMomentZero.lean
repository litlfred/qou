/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.GammaThird
import QOU.Transcendental.MathlibExt.SchlafliBessel.IntegralCubicMoment

/-!
# `cubicMoment_zero`

Part of the proof of Johansson's Lemma 3.9: the Airy function on the ray. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `cubicMoment_zero`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology
open scoped Nat

theorem cubicMoment_zero : cubicMoment 0 * (√3 / 2) = Real.pi * airyAiZero := by
  have hG : Real.Gamma (2 / 3) ≠ 0 := (Real.Gamma_pos_of_pos (by norm_num)).ne'
  have h3 : (3 : ℝ) ^ (1 / 3 : ℝ) * (1 / 3) = 3 ^ (-(2 / 3) : ℝ) := by
    rw [show (-(2 / 3) : ℝ) = 1 / 3 - 1 by norm_num, Real.rpow_sub_one (by norm_num)]; ring
  rw [cubicMoment, airyAiZero, ← gamma_third, Nat.cast_zero, zero_add, h3]
  field_simp

end MathlibExt.BesselAiry
