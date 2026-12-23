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
import QOU.Transcendental.MathlibExt.LineResidue.EqZeroOfTendstoNat

/-!
# Residues along horizontal lines

Archimedean step: T3 `phases_independent`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- **Independence of phases**: distinct roots of unity `z i` and polynomials `D i` with `∑ (z i)ᵏ D i (k) → 0` give `D = 0`. -/
theorem phases_independent {ι : Type*} [DecidableEq ι] (S : Finset ι) {z : ι → ℂ} (hz : Set.InjOn z S) {M : ℕ} (hM : 0 < M)
    (hzM : ∀ i ∈ S, z i ^ M = 1) {D : ι → ℂ[X]}
    (h : Tendsto (fun k : ℕ => ∑ i ∈ S, z i ^ k * (D i).eval (k : ℂ)) atTop (𝓝 0)) : ∀ i ∈ S, D i = 0 := by
  have h1 : ∀ k₀ : ℕ, ∑ i ∈ S, C (z i ^ k₀) * D i = 0 := by
    intro k₀
    have hs : Tendsto (fun t : ℕ => k₀ + M * t) atTop atTop :=
      tendsto_atTop_mono (fun t => (Nat.le_mul_of_pos_left t hM).trans (Nat.le_add_left _ _)) tendsto_id
    refine eq_zero_of_tendsto_nat hs ((h.comp hs).congr fun t => ?_)
    simp only [Function.comp, eval_finset_sum, eval_mul, eval_C]
    refine Finset.sum_congr rfl fun i hi => ?_
    rw [pow_add, pow_mul, hzM i hi, one_pow, mul_one]
  -- linear combinations: every polynomial in `z`
  have h2 : ∀ (g : ℂ[X]) (a : ℕ), ∑ i ∈ S, g.eval (z i) * (D i).coeff a = 0 := by
    intro g a
    have : ∀ k₀ : ℕ, ∑ i ∈ S, z i ^ k₀ * (D i).coeff a = 0 := fun k₀ => by
      have := congrArg (fun A : ℂ[X] => A.coeff a) (h1 k₀)
      simpa only [finset_sum_coeff, coeff_C_mul, coeff_zero] using this
    simp only [eval_eq_sum_range, Finset.sum_mul]
    rw [Finset.sum_comm]
    refine Finset.sum_eq_zero fun j _ => ?_
    have := congrArg (fun x => g.coeff j * x) (this j)
    simp only [Finset.mul_sum, mul_zero] at this
    rw [← this]; exact Finset.sum_congr rfl fun i _ => by ring
  intro i hi
  ext a
  have h3 := h2 (∏ j ∈ S.erase i, (X - C (z j))) a
  rw [Finset.sum_eq_single_of_mem i hi fun j hj hji => by
    rw [eval_prod, Finset.prod_eq_zero (Finset.mem_erase.2 ⟨hji, hj⟩) (by simp), zero_mul]] at h3
  rw [coeff_zero]
  refine (mul_eq_zero.1 h3).resolve_left ?_
  rw [eval_prod]
  refine Finset.prod_ne_zero_iff.2 fun j hj => ?_
  rw [eval_sub, eval_X, eval_C, sub_ne_zero]
  exact fun h => Finset.ne_of_mem_erase hj (hz (Finset.mem_of_mem_erase hj) hi h.symm)

end Complex.LineResidue
