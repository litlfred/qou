/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Complex.HasPrimitives
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Integral.IntegralEqImproper

/-!
# `integrableOn_euler`

Part of the proof of Johansson's Lemma 3.9: Hankel's integral for −2 < s < −1. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `integrableOn_euler`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology
open scoped Nat

theorem integrableOn_euler {a s : ℝ} (ha : 0 < a) (hs : s < 0) :
    IntegrableOn (fun t : ℝ => t ^ (-s - 1) * Real.exp (-(a * t))) (Ioi 0) := by
  have h := integrableOn_rpow_mul_exp_neg_mul_rpow (s := -s - 1) (by linarith) zero_lt_one ha
  simpa only [Real.rpow_one, neg_mul] using h

end MathlibExt.BesselAiry
