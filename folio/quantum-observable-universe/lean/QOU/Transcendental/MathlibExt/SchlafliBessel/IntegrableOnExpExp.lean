/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.IsBigOExpExp

/-!
# `integrableOn_exp_exp`

Part of the proof of Johansson's Lemma 3.9: Hankel's integral, recursion in the exponent. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `integrableOn_exp_exp`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology Asymptotics

theorem integrableOn_exp_exp {a : ℝ} (ha : 0 < a) (s c : ℝ) :
    IntegrableOn (fun x : ℝ => Real.exp (-(a * Real.exp x) - s * x)) (Ioi c) :=
  integrable_of_isBigO_exp_neg one_pos (by fun_prop) (isBigO_exp_exp ha s)

end MathlibExt.BesselAiry
