/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.IntegralCubicMoment

/-!
# `cubicMoment_add_three`

Part of the proof of Johansson's Lemma 3.9: the Airy function on the ray. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `cubicMoment_add_three`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology
open scoped Nat

theorem cubicMoment_add_three (n : ℕ) : cubicMoment (n + 3) = (n + 1) * cubicMoment n := by
  have h : (((n + 3 : ℕ) : ℝ) + 1) / 3 = ((n : ℝ) + 1) / 3 + 1 := by push_cast; ring
  have hn : ((n : ℝ) + 1) / 3 ≠ 0 := by positivity
  rw [cubicMoment, cubicMoment, h, Real.rpow_add_one (by norm_num), Real.Gamma_add_one hn]
  ring

end MathlibExt.BesselAiry
