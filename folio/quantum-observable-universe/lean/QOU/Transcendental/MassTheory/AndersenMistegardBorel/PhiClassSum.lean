/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Calculus.DSlope
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Polynomial.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Topology.Algebra.Polynomial
import MathlibExt.PhaseClass
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.SurgeryDefs
import QOU.Transcendental.MathlibExt.LineResidue.Defs
import QOU.Transcendental.MathlibExt.LineResidue.SinhAddInt

/-!
# Seifert homology spheres: the surgery sum and its expansion

Archimedean step: T3 `Phi_class_sum`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace QOU.Mass.AndersenMistegard
open Complex Complex.LineResidue

variable {n : ℕ}

/-- **Sum over a phase class**: `∑ Φ(iπm + u)` over the `m` modulo `2P` with `m²` fixed modulo `4P` is a multiple of `Φ(u)`. -/
theorem Phi_class_sum (p : Fin n → ℕ) (hp : ∀ j, p j ≠ 0) (hc : Pairwise fun i j => Nat.Coprime (p i) (p j)) (r : ℤ) :
    ∃ c : ℂ, ∀ u : ℂ, ∑ m ∈ phaseClass (∏ i, p i) r, Phi p (m * π * I + u) = c * Phi p u := by
  refine ⟨∑ m ∈ phaseClass (∏ i, p i) r, (((-1 : ℂ) ^ m) ^ (n - 2))⁻¹ * ∏ i, cosh (m * π * I / p i), fun u => ?_⟩
  have s1 : ∀ (x : ℂ) (t : ℤ), exp (x + t * (2 * π * I)) = exp x := fun x t => by rw [exp_add, exp_int_mul_two_pi_mul_I, mul_one]
  have s2 : ∀ (x : ℂ) (t : ℤ), exp (-(x + t * (2 * π * I))) = exp (-x) := fun x t => by rw [exp_neg, s1, exp_neg]
  have s3 : ∀ (x : ℂ) (t : ℤ), sinh (x + t * (2 * π * I)) = sinh x := fun x t => by rw [sinh, s1, s2, sinh]
  have s4 : ∀ (x : ℂ) (t : ℤ), cosh (x + t * (2 * π * I)) = cosh x := fun x t => by rw [cosh, s1, s2, cosh]
  have hpc : ∀ i, (p i : ℂ) ≠ 0 := fun i => Nat.cast_ne_zero.2 (hp i)
  have h := class_sum_average (R := ℂ) two_ne_zero p hp hc r (S := fun i m => sinh ((m * π * I + u) / p i))
    (C := fun i m => cosh (m * π * I / p i)) (v := fun i => sinh (u / p i)) (ε := fun m => (((-1 : ℂ) ^ m) ^ (n - 2))⁻¹)
    (fun i m t => by
      have := hpc i
      beta_reduce
      rw [← s3 ((m * π * I + u) / p i) t]; congr 1; push_cast; field_simp; ring)
    (fun i m t => by
      have := hpc i
      beta_reduce
      rw [← s4 (m * π * I / p i) t]; congr 1; push_cast; field_simp)
    (fun i m => by
      have e : (((-m : ℤ) : ℂ) * π * I + u) / p i = -(m * π * I / p i) + u / p i := by push_cast; ring
      try simp only
      rw [e, add_div, sinh_add, sinh_add, sinh_neg, cosh_neg]; ring)
    (fun m t => by (try simp only); rw [zpow_add₀ (by norm_num), zpow_mul]; norm_num)
  simp only [Finset.prod_mul_distrib] at h
  have e : ∀ m : ℤ, Phi p (m * π * I + u) = 1 / 4 * (sinh u ^ (n - 2))⁻¹ * ((((-1 : ℂ) ^ m) ^ (n - 2))⁻¹ * ∏ i, sinh ((m * π * I + u) / p i)) :=
    fun m => by rw [Phi, sinh_add_int, mul_pow, mul_inv]; ring
  simp_rw [e]
  rw [← Finset.mul_sum, h, Phi, Finset.sum_mul, Finset.mul_sum]
  exact Finset.sum_congr rfl fun m _ => by ring

end QOU.Mass.AndersenMistegard
