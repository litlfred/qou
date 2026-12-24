/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Calculus.DSlope
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.GaussKernelDecay
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.GaussKernelDifferentiable
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.PhiAnalyticAtZero
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.PhiDifferentiableAt
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.SurgeryDefs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.IntegralShiftToReal
import QOU.Transcendental.MathlibExt.LineResidue.Defs
import QOU.Transcendental.MathlibExt.LineResidue.SinhDiagEqZero

/-!
# Seifert homology spheres: the surgery sum and its expansion

Archimedean step: T3 `diag_integral_shift`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace QOU.Mass.AndersenMistegard
open Complex Complex.LineResidue
open Complex.Faddeev (integral_shift_to_real)

variable {n : ℕ}

/-- the Gaussian integral of `Φ` along the diagonal can be taken on any nearby parallel line -/
theorem diag_integral_shift (hn : 3 ≤ n) (p : Fin n → ℕ) (hp : ∀ j, p j ≠ 0) {P k : ℕ} (hP : P ≠ 0) (hk : 0 < k)
    {δ : ℝ} (h0 : 0 < δ) (h1 : δ < 1) :
    ∫ x : ℝ, Phi p ((1 + I) * (x + (-δ : ℝ) * I)) * gaussKernel P k ((1 + I) * (x + (-δ : ℝ) * I))
      = ∫ x : ℝ, Phi p ((1 + I) * x) * gaussKernel P k ((1 + I) * x) := by
  obtain ⟨C, hC⟩ := gaussKernel_decay p hp hP hk 1 zero_le_one
  have hU : IsOpen {s : ℂ | -1 < s.im ∧ s.im < 1} :=
    (isOpen_lt continuous_const continuous_im).inter (isOpen_lt continuous_im continuous_const)
  have hdiff : DifferentiableOn ℂ (fun z => Phi p ((1 + I) * z) * gaussKernel P k ((1 + I) * z)) {s : ℂ | -1 < s.im ∧ s.im < 1} := by
    intro s hs
    have hd : DifferentiableAt ℂ (Phi p) ((1 + I) * s) := by
      by_cases h : sinh ((1 + I) * s) = 0
      · obtain ⟨m, e1, e2⟩ := sinh_diag_eq_zero h
        have hpi := Real.pi_gt_three
        have hm : m = 0 := by
          have a1 : (m : ℝ) < 1 := by have := hs.2; rw [e2] at this; by_contra hh; push_neg at hh; nlinarith
          have a2 : (-1 : ℝ) < m := by have := hs.1; rw [e2] at this; by_contra hh; push_neg at hh; nlinarith
          have b1 : m < 1 := by exact_mod_cast a1
          have b2 : -1 < m := by exact_mod_cast a2
          omega
        rw [e1, hm, Int.cast_zero, zero_mul, zero_mul]
        exact (Phi_analyticAt_zero hn p).1.differentiableAt
      · exact Phi_differentiableAt p h
    refine DifferentiableAt.differentiableWithinAt (DifferentiableAt.mul ?_ ?_)
    · exact DifferentiableAt.comp (g := Phi p) (f := fun z => (1 + I) * z) s hd (by fun_prop)
    · exact DifferentiableAt.comp (g := gaussKernel P k) (f := fun z => (1 + I) * z) s (gaussKernel_differentiable P k _) (by fun_prop)
  have key := integral_shift_to_real (R := fun s => (fun z => Phi p ((1 + I) * z) * gaussKernel P k ((1 + I) * z)) (s + (-δ : ℝ) * I))
    (U := (fun s : ℂ => s + (-δ : ℝ) * I) ⁻¹' {s : ℂ | -1 < s.im ∧ s.im < 1}) (c := δ) (C := C) (X := 1 + 1) h0
    (fun s h2 h3 => by simp only [mem_preimage, mem_setOf_eq, add_im, mul_im, ofReal_re, I_im, ofReal_im, I_re]; constructor <;> linarith)
    (hU.preimage (by fun_prop)) (hdiff.comp (by fun_prop) fun s hs => hs)
    (fun s h2 h3 h4 => by
      have := (hC (s + (-δ : ℝ) * I) (by simp; rw [abs_le]; constructor <;> linarith) (by simpa using h4)).1
      simpa using this)
  rw [← key.2]
  refine integral_congr_ae (Eventually.of_forall fun x => ?_)
  simp only [ofReal_neg, neg_mul, add_neg_cancel_right]

end QOU.Mass.AndersenMistegard
