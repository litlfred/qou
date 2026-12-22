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
import QOU.Transcendental.MathlibExt.BesselAiryReal.BesselJHasSum

/-!
# `continuous_schlafli`

Part of the proof of Johansson's Lemma 3.9: Schläfli's integral. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `continuous_schlafli`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology
open scoped Nat

/-- The integrand of Schläfli's integral. -/
noncomputable def schlafli (r ν : ℝ) (w : ℂ) : ℂ := cexp (r * Complex.sinh w - ν * w)

@[fun_prop]
theorem continuous_schlafli (r ν : ℝ) : Continuous (schlafli r ν) := by
  unfold schlafli; fun_prop

end MathlibExt.BesselAiry
