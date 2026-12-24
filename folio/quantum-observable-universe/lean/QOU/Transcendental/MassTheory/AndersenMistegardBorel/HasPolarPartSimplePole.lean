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
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.PhiDifferentiableAt
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.SurgeryDefs
import QOU.Transcendental.MathlibExt.LineResidue.BernoulliFactorCompAnalyticAt
import QOU.Transcendental.MathlibExt.LineResidue.BernoulliFactorZero
import QOU.Transcendental.MathlibExt.LineResidue.Defs
import QOU.Transcendental.MathlibExt.LineResidue.ExistsTaylor
import QOU.Transcendental.MathlibExt.LineResidue.ExpMulInvOneSubExp
import QOU.Transcendental.MathlibExt.LineResidue.ExpNegTwoPiIInt

/-!
# Seifert homology spheres: the surgery sum and its expansion

Archimedean step: T3 `hasPolarPart_simple_pole`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace QOU.Mass.AndersenMistegard
open Complex Complex.LineResidue

variable {n : ℕ}

/-- a simple pole at `iπm/k` when `k ∤ m` -/
theorem hasPolarPart_simple_pole (p : Fin n → ℕ) {P k : ℕ} (hk : 0 < k) {m : ℕ} (hm : ¬ k ∣ m) :
    ∃ B : ℂ[X], HasPolarPart (fun u => levelIntegrand p P k (m * π * I / k + u)) 0 B ∧
      B.coeff 1 = Phi p (m * π * I / k) * gaussKernel P k (m * π * I / k) * (2 * (k : ℂ))⁻¹ := by
  have hk0 : (k : ℂ) ≠ 0 := by exact_mod_cast hk.ne'
  set w : ℂ := m * π * I / k with hw
  have hs : sinh w ≠ 0 := fun h => by
    have h1 : sin (m * π / k : ℂ) = 0 := by
      have e : w = (m * π / k : ℂ) * I := by rw [hw]; ring
      rw [e, sinh_mul_I] at h
      exact (mul_eq_zero.1 h).resolve_right I_ne_zero
    obtain ⟨t, ht⟩ := sin_eq_zero_iff.1 h1
    have hπ : (π : ℂ) ≠ 0 := ofReal_ne_zero.2 Real.pi_ne_zero
    have h2 : (m : ℂ) = k * t := by field_simp at ht; linear_combination ht
    have h3 : (k : ℤ) ∣ m := ⟨t, by exact_mod_cast h2⟩
    exact hm (by exact_mod_cast h3)
  have aP : AnalyticAt ℂ (fun u => Phi p (w + u)) 0 := by
    refine AnalyticAt.comp' (g := Phi p) (f := fun u : ℂ => w + u) ?_ (by fun_prop)
    simp only [add_zero]
    rw [analyticAt_iff_eventually_differentiableAt]
    filter_upwards [(continuous_sinh.continuousAt (x := w)).eventually_ne hs] with v hv using Phi_differentiableAt p hv
  have aK : AnalyticAt ℂ (fun u => gaussKernel P k (w + u)) 0 := by
    unfold gaussKernel; simp only [div_eq_mul_inv]; fun_prop
  obtain ⟨c, R, hR, hc, e⟩ := exists_taylor 1 _ (((aP.mul aK).mul (analyticAt_const (v := (k:ℂ)⁻¹))).mul (bernoulliFactor_comp_analyticAt 0 k))
  refine ⟨C (c 0) * X, ⟨R, hR, ?_⟩, ?_⟩
  · filter_upwards [self_mem_nhdsWithin] with u hu
    have hu : u ≠ 0 := hu
    have h1 : exp (-2 * k * (w + u)) = exp (-2 * (k * u)) := by
      have := exp_neg_two_pi_I_int (m : ℤ)
      rw [show -2 * k * (w + u) = -(2 * π * I * ((m : ℤ) : ℂ)) + -2 * (k * u) by rw [hw]; push_cast; field_simp; ring, exp_add, this, one_mul]
    have h2 := exp_mul_inv_one_sub_exp 0 (k * u)
    rw [zero_mul, exp_zero, one_mul] at h2
    have h3 := e u
    simp only [Pi.mul_apply, Finset.sum_range_one, pow_zero, pow_one, mul_one] at h3
    rw [levelIntegrand, h1, h2, mul_inv, eval_mul, eval_C, eval_X, sub_zero]
    rw [show Phi p (w + u) * gaussKernel P k (w + u) * ((k : ℂ)⁻¹ * u⁻¹ * bernoulliFactor 0 (k * u)) = (Phi p (w + u) * gaussKernel P k (w + u) * (k : ℂ)⁻¹ * bernoulliFactor 0 (k * u)) * u⁻¹ by ring, h3]
    field_simp
  · rw [coeff_C_mul_X, if_pos rfl, hc one_pos]
    simp only [Pi.mul_apply, mul_zero, add_zero, bernoulliFactor_zero, mul_inv]; ring

end QOU.Mass.AndersenMistegard
