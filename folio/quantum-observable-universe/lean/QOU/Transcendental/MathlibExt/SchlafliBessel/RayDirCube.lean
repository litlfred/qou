/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.SinhLeMulCosh
import Mathlib.Analysis.SumOverResidueClass
import QOU.Transcendental.MathlibExt.BesselAiryReal.AiryAiZero
import QOU.Transcendental.MathlibExt.BesselAiryReal.BesselJHasSum

/-!
# `rayDir_cube`

Part of the proof of Johansson's Lemma 3.9: the Airy function on the ray. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `rayDir_cube`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology
open scoped Nat

theorem rayDir_cube : rayDir ^ 3 = -1 := by
  have h : √3 * √3 = 3 := Real.mul_self_sqrt (by norm_num)
  have h2 : √3 ^ 3 = 3 * √3 := by rw [pow_succ, pow_two, h]
  apply Complex.ext <;> simp [rayDir, pow_succ] <;> nlinarith

end MathlibExt.BesselAiry
