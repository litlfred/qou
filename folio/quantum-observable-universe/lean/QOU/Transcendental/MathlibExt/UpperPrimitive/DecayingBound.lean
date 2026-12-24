import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Analysis.Complex.Liouville
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

/-!
# The decay holds above every positive height

Step of Haberland's formula, `QOU.Transcendental.Zeta.HaberlandPairing.HaberlandFormula`.

Archimedean step: T3 Decaying.bound
-/

set_option autoImplicit false

namespace UpperPrimitive
open Complex MeasureTheory Set Filter Topology ComplexConjugate

variable {h : ℂ → ℂ}

/-- Holomorphic on the upper half-plane, with exponential decay towards `i∞` that is locally uniform
in the real part. -/
structure Decaying (h : ℂ → ℂ) : Prop where
  diff : DifferentiableOn ℂ h {z | 0 < z.im}
  decay : ∀ R : ℝ, ∃ C : ℝ, ∀ z : ℂ, |z.re| ≤ R → 1 ≤ z.im → ‖h z‖ ≤ C * Real.exp (-z.im)

/-- The decay holds above every positive height. -/
theorem Decaying.bound (H : Decaying h) (R : ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ z : ℂ, |z.re| ≤ R → ε ≤ z.im → ‖h z‖ ≤ C * Real.exp (-z.im) := by
  obtain ⟨C, hC⟩ := H.decay R
  have hK : IsCompact (Icc (-R) R ×ℂ Icc ε 1) := isCompact_Icc.reProdIm isCompact_Icc
  obtain ⟨M, hM⟩ := hK.exists_bound_of_continuousOn (f := h) (H.diff.continuousOn.mono fun z hz =>
    lt_of_lt_of_le hε hz.2.1)
  refine ⟨|C| + |M| * Real.exp 1, by positivity, fun z hz hi => ?_⟩
  rcases le_total 1 z.im with h1 | h1
  · refine (hC z hz h1).trans ?_
    gcongr
    exact (le_abs_self C).trans (le_add_of_nonneg_right (by positivity))
  · refine (hM z ⟨abs_le.mp hz, hi, h1⟩).trans ?_
    have : (1 : ℝ) ≤ Real.exp 1 * Real.exp (-z.im) := by
      rw [← Real.exp_add]; exact Real.one_le_exp (by linarith)
    nlinarith [le_abs_self M, abs_nonneg M, abs_nonneg C, Real.exp_pos (-z.im),
      mul_nonneg (abs_nonneg C) (Real.exp_pos (-z.im)).le, mul_le_mul_of_nonneg_left this (abs_nonneg M)]

end UpperPrimitive
