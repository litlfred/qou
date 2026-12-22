/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.HankelLine

/-!
# `continuous_hankel`

Part of the proof of Johansson's Lemma 3.9: Hankel's integral, recursion in the exponent. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `continuous_hankel`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology Asymptotics

@[fun_prop]
theorem continuous_hankel (a s : ℝ) : Continuous (hankel a s) := by
  unfold hankel; fun_prop

end MathlibExt.BesselAiry
