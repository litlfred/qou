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
import Mathlib.Analysis.SumOverResidueClass
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Topology.UniformSpace.UniformConvergence
import QOU.Transcendental.BraidKnotOctonion.JohanssonBesselEdge
import QOU.Transcendental.MathlibExt.BesselAiryReal.AiryAiZero
import QOU.Transcendental.MathlibExt.BesselAiryReal.BesselJHasSum

/-!
# `tendsto_scale`

Part of the proof of Johansson's Lemma 3.9: the lemma itself. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `tendsto_scale`
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.JohanssonBesselEdge

open Real Filter Topology MathlibExt.BesselAiry MeasureTheory Set

theorem tendsto_scale : Tendsto (fun α : ℝ => α ^ (-(1 / 6 : ℝ))) atTop (𝓝[>] 0) := by
  rw [tendsto_nhdsWithin_iff]
  exact ⟨tendsto_rpow_neg_atTop (by norm_num),
    (eventually_gt_atTop 0).mono fun α hα => rpow_pos_of_pos hα _⟩

end QOU.BraidsAndKnots.JohanssonBesselEdge
