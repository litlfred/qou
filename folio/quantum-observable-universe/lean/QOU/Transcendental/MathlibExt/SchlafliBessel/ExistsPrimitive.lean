/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Complex.HasPrimitives
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Integral.IntegralEqImproper

/-!
# `exists_primitive`

Part of the proof of Johansson's Lemma 3.9: bending the contour. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `exists_primitive`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology

theorem exists_primitive {f : ℂ → ℂ} (hf : Differentiable ℂ f) :
    ∃ G : ℂ → ℂ, ∀ w, HasDerivAt G (f w) w :=
  ⟨fun w => wedgeIntegral 0 w f, fun w =>
    (hf.differentiableOn (s := Metric.ball 0 (‖w‖ + 1))).isConservativeOn.hasDerivAt_wedgeIntegral
      hf.continuous.continuousOn (by simp)⟩

end MathlibExt.BesselAiry
