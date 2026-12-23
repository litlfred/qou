/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.HankelLine
import QOU.Transcendental.MathlibExt.SchlafliBessel.IntegrableOnExpExp

/-!
# `integrableOn_hankel_line`

Part of the proof of Johansson's Lemma 3.9: Hankel's integral, recursion in the exponent. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `integrableOn_hankel_line`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology Asymptotics

theorem integrableOn_hankel_line {a : ℝ} (ha : 0 < a) (s c : ℝ) :
    IntegrableOn (fun x : ℝ => hankel a s (x + Real.pi * I)) (Ioi c) := by
  simp only [hankel_line]
  exact ((integrableOn_exp_exp ha s c).ofReal).mul_const _

end MathlibExt.BesselAiry
