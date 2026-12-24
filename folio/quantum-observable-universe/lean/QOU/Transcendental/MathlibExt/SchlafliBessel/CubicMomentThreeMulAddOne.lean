/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.CubicMomentAddThree
import QOU.Transcendental.MathlibExt.SchlafliBessel.IntegralCubicMoment

/-!
# `cubicMoment_three_mul_add_one`

Part of the proof of Johansson's Lemma 3.9: the Airy function on the ray. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `cubicMoment_three_mul_add_one`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology
open scoped Nat

theorem cubicMoment_three_mul_add_one (k : ℕ) :
    cubicMoment (3 * k + 1) / (3 * k + 1)! = cubicMoment 1 * airyB k := by
  induction k with
  | zero => simp [airyB]
  | succ k ih =>
    rw [show 3 * (k + 1) + 1 = 3 * k + 1 + 3 by ring, cubicMoment_add_three, airyB,
      ← mul_div_assoc, ← ih]
    simp only [Nat.factorial_succ]
    push_cast
    have : ((3 * k)! : ℝ) ≠ 0 := by positivity
    field_simp
    ring

end MathlibExt.BesselAiry
