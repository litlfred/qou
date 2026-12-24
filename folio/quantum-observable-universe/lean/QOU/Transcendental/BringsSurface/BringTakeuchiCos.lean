/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.BringsSurface.BringLengthSpectrum

set_option autoImplicit false

/-!
# Takeuchi's quantity for `(2,4,5)`, as cosines

The algebraic statement is `QOU.BringLengthSpectrum.takeuchi_lambda_eq` over any commutative
ring (`r² = 5`, `2c₄² = 1`, `4c₅ = 1 + r`). This module only identifies `cos(π/2)`, `cos(π/4)`, `cos(π/5)` with
`0`, `√2/2`, `(1 + √5)/4`.

Archimedean step: T3 `Real.cos_pi_div_five` (with `Real.cos_pi_div_four`, `Real.cos_pi_div_two`).
-/

namespace QOU.Transcendental.BringTakeuchiCos

open Real

theorem takeuchi_lambda_cos :
    cos (π / 2) ^ 2 + cos (π / 4) ^ 2 + cos (π / 5) ^ 2
      + 2 * cos (π / 2) * cos (π / 4) * cos (π / 5) - 1 = (√5 - 1) / 8 := by
  have h2 : 2 * (√2 / 2) ^ 2 = (1 : ℝ) := by
    rw [div_pow, Real.sq_sqrt (by norm_num)]; norm_num
  have h5 : 4 * ((1 + √5) / 4) = 1 + √5 := by ring
  have := QOU.BringLengthSpectrum.takeuchi_lambda_eq √5 (√2 / 2) ((1 + √5) / 4) h2 h5
    (Real.sq_sqrt (by norm_num))
  rw [cos_pi_div_two, cos_pi_div_four, cos_pi_div_five]
  linear_combination this / 16

end QOU.Transcendental.BringTakeuchiCos
