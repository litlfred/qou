/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Analytic.OfScalars
import Mathlib.Analysis.Calculus.DSlope
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Analysis.Polynomial.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.MeasureTheory.Integral.Gamma
import Mathlib.Topology.Algebra.Polynomial
import QOU.Transcendental.MassTheory.AndersenMistegardBorel
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.GaussKernelDiag
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.PhiDiagBound
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.PhiDiagContinuous
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.SurgeryDefs
import QOU.Transcendental.MathlibExt.LineResidue.Defs
import QOU.Transcendental.MathlibExt.LineResidue.WatsonGaussian

/-!
# Seifert homology spheres: the surgery sum and its expansion

Archimedean step: T3 `gauss_expansion`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace QOU.Mass.AndersenMistegard
open Complex Complex.LineResidue

variable {n : ℕ}

/-- the expansion of the Gaussian integral -/
theorem gauss_expansion (hn : 3 ≤ n) (p : Fin n → ℕ) (hp : ∀ j, p j ≠ 0) {P : ℕ} (hP : P ≠ 0) {a : ℕ → ℂ}
    (ha : ∀ N, (fun w => Phi p w - ∑ l ∈ Finset.range N, a l * w ^ (2 * l)) =O[𝓝 0] fun w => ‖w‖ ^ (2 * N)) (N : ℕ) :
    (fun k : ℕ => (1 + I) / (π * I) * (∫ x : ℝ, Phi p ((1 + I) * x) * gaussKernel P k ((1 + I) * x)) -
      ∑ l ∈ Finset.range N, zeroCoeff P a l * (k : ℂ) ^ (-((l : ℂ) + 1 / 2))) =O[atTop] fun k : ℕ => (k : ℝ) ^ (-((N : ℝ) + 1 / 2)) := by
  have hP0 : (0 : ℝ) < P := by exact_mod_cast Nat.pos_of_ne_zero hP
  have hb : (0 : ℝ) < (π * P)⁻¹ := inv_pos.2 (mul_pos Real.pi_pos hP0)
  obtain ⟨C, hC⟩ := Phi_diag_bound hn p hp
  have ht : Tendsto (fun x : ℝ => (1 + I) * (x : ℂ)) (𝓝 0) (𝓝 0) := by
    simpa using (by fun_prop : Continuous fun x : ℝ => (1 + I) * (x : ℂ)).tendsto 0
  have h0 : (fun x : ℝ => Phi p ((1 + I) * x) - ∑ l ∈ Finset.range N, a l * (1 + I) ^ (2 * l) * (x : ℂ) ^ (2 * l)) =O[𝓝 0] fun x : ℝ => |x| ^ (2 * N) := by
    refine (((ha N).comp_tendsto ht).congr_left fun x => ?_).trans ?_
    · simp only [Function.comp]; congr 1
      exact Finset.sum_congr rfl fun l _ => by rw [mul_pow]; ring
    · refine IsBigO.of_bound (‖(1 + I : ℂ)‖ ^ (2 * N)) (Eventually.of_forall fun x => ?_)
      simp only [Function.comp]
      rw [norm_pow, norm_norm, norm_mul, norm_real, mul_pow, norm_pow, Real.norm_eq_abs, Real.norm_eq_abs, abs_abs]
  have hw := (watson_gaussian (Phi_diag_continuous hn p) hb (Nat.cast_nonneg n) hC N h0).const_mul_left ((1 + I) / (π * I))
  refine hw.congr' ?_ EventuallyEq.rfl
  filter_upwards [eventually_ge_atTop 1] with k hk
  have hk0 : (0 : ℝ) ≤ k := Nat.cast_nonneg k
  rw [mul_sub, Finset.mul_sum]
  congr 1
  · congr 1
    refine integral_congr_ae (Eventually.of_forall fun x => ?_)
    simp only
    rw [gaussKernel_diag hP, ofReal_exp]; congr 2; push_cast; field_simp
  · refine Finset.sum_congr rfl fun l _ => ?_
    have h1 : (k : ℂ) ^ (-((l : ℂ) + 1 / 2)) = (((k : ℝ) ^ (-((l : ℝ) + 1 / 2)) : ℝ) : ℂ) := by
      rw [ofReal_cpow hk0]; push_cast; rfl
    rw [zeroCoeff, h1, Real.mul_rpow hb.le hk0]; push_cast; ring

end QOU.Mass.AndersenMistegard
