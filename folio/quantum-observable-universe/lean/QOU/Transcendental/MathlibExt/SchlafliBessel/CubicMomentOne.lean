/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.GammaThird
import QOU.Transcendental.MathlibExt.SchlafliBessel.IntegralCubicMoment

/-!
# `cubicMoment_one`

Part of the proof of Johansson's Lemma 3.9: the Airy function on the ray. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `cubicMoment_one`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology
open scoped Nat

theorem cubicMoment_one : cubicMoment 1 * (√3 / 2) = -(Real.pi * airyAiPrimeZero) := by
  have hG : Real.Gamma (1 / 3) ≠ 0 := (Real.Gamma_pos_of_pos (by norm_num)).ne'
  have h3 : (3 : ℝ) ^ (2 / 3 : ℝ) * (1 / 3) = 3 ^ (-(1 / 3) : ℝ) := by
    rw [show (-(1 / 3) : ℝ) = 2 / 3 - 1 by norm_num, Real.rpow_sub_one (by norm_num)]; ring
  rw [cubicMoment, airyAiPrimeZero, ← gamma_third, Nat.cast_one,
    show ((1 : ℝ) + 1) / 3 = 2 / 3 by norm_num, h3]
  field_simp

end MathlibExt.BesselAiry
