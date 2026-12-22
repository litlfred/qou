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
# `scale_eqs`

Part of the proof of Johansson's Lemma 3.9: the lemma itself. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `scale_eqs`
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.JohanssonBesselEdge

open Real Filter Topology MathlibExt.BesselAiry MeasureTheory Set

/-- The scale `h = α^{−1/6}`. -/
theorem scale_eqs {α : ℝ} (hα : 0 < α) (ξ : ℝ) :
    α ^ (1 / 6 : ℝ) = (α ^ (-(1 / 6 : ℝ)))⁻¹ ∧ 2 * √α = 2 / (α ^ (-(1 / 6 : ℝ))) ^ 3 ∧
      edgeOrder α ξ = 2 / (α ^ (-(1 / 6 : ℝ))) ^ 3 + ξ / α ^ (-(1 / 6 : ℝ)) := by
  have h1 : α ^ (1 / 6 : ℝ) = (α ^ (-(1 / 6 : ℝ)))⁻¹ := by rw [rpow_neg hα.le, inv_inv]
  have h2 : 2 * √α = 2 / (α ^ (-(1 / 6 : ℝ))) ^ 3 := by
    have e : (α ^ (-(1 / 6 : ℝ))) ^ 3 = (√α)⁻¹ := by
      rw [← rpow_natCast, ← rpow_mul hα.le, sqrt_eq_rpow, ← rpow_neg hα.le]
      norm_num
    rw [e, div_inv_eq_mul]
  exact ⟨h1, h2, by rw [edgeOrder, h1, h2, div_eq_mul_inv ξ]⟩

end QOU.BraidsAndKnots.JohanssonBesselEdge
