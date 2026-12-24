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
import MathlibExt.FilterDvdEmod
import QOU.Transcendental.MassTheory.AndersenMistegardBorel
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.SeifertSphere
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.SurgeryDefs
import QOU.Transcendental.MathlibExt.LineResidue.Defs

/-!
# Seifert homology spheres: the surgery sum and its expansion

Archimedean step: T3 `poleClause`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace QOU.Mass.AndersenMistegard
open Complex Complex.LineResidue

variable {n : ℕ}

/-- Clause 3 of Theorem 2, read modulo `2πiℤ`, for the homology sphere `Σ(p₁,…,pₙ)`. -/
theorem poleClause (hn : 3 ≤ n) (p : Fin n → ℕ) (h2 : ∀ j, 2 ≤ p j) (hc : Pairwise fun i j => Nat.Coprime (p i) (p j))
    (hN : (seifertSphere hn p h2 hc).NoIntegralCS) : (seifertSphere hn p h2 hc).PoleClause := by
  rw [thm2_poles_iff]
  have hp : ∀ j, p j ≠ 0 := fun j => by have := h2 j; omega
  have hP : ∏ j, p j ≠ 0 := Finset.prod_ne_zero_iff.2 fun j _ => hp j
  change {ζ : ℂ | ∃ m : ℤ, m ≠ 0 ∧ divCount p m + 3 ≤ n ∧ ∃ k : ℤ, ζ = (m : ℂ) ^ 2 * π * I / (2 * (∏ j, p j : ℕ)) + 2 * π * I * k}
    = {ζ : ℂ | ∃ θ ∈ csSet p, ∃ k : ℤ, ζ = -2 * π * I * θ + 2 * π * I * k}
  set P := ∏ j, p j with hPd
  have hP' : (P : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hP
  have h4 : (0 : ℤ) < 2 * P := by have := Nat.pos_of_ne_zero hP; positivity
  have key : ∀ m : ℤ, (m : ℂ) ^ 2 * π * I / (2 * P) = -2 * π * I * csRep P m + 2 * π * I * ((m ^ 2 / (4 * P) : ℤ) : ℂ) := fun m => by
    have h1 : (m : ℂ) ^ 2 = ((m ^ 2 % (4 * P) : ℤ) : ℂ) + 4 * P * ((m ^ 2 / (4 * P) : ℤ) : ℂ) := by
      have := congrArg (Int.cast : ℤ → ℂ) (Int.emod_add_mul_ediv (m ^ 2) (4 * (P : ℤ)))
      rw [Int.cast_add, Int.cast_mul, Int.cast_mul, Int.cast_pow] at this
      exact_mod_cast this.symm
    rw [h1, csRep]; field_simp; ring
  ext ζ
  constructor
  · rintro ⟨m, hm, hd, k, rfl⟩
    have e : (m % (2 * P)) ^ 2 % (4 * P) = m ^ 2 % (4 * P) := by
      have h1 := Int.emod_add_mul_ediv m (2 * P)
      set t := m / (2 * P)
      rw [eq_sub_of_add_eq h1, show (m - 2 * P * t) ^ 2 = m ^ 2 + 4 * P * (P * t ^ 2 - m * t) by ring, Int.add_mul_emod_self_left]
    refine ⟨csRep P (m % (2 * P)), Finset.mem_image_of_mem _ (Finset.mem_filter.2 ⟨Finset.mem_Ico.2
      ⟨Int.emod_nonneg _ h4.ne', Int.emod_lt_of_pos _ h4⟩, by rw [divCount, filter_dvd_emod]; exact hd, fun h0 => ?_⟩), k + m ^ 2 / (4 * P), ?_⟩
    · rw [← hPd, e] at h0
      exact hN m hm hd (Int.dvd_of_emod_eq_zero h0)
    · rw [key m, csRep, csRep, e]; push_cast; ring
  · rintro ⟨θ, hθ, k, rfl⟩
    obtain ⟨m, hm, rfl⟩ := Finset.mem_image.1 hθ
    obtain ⟨-, hd, h0⟩ := Finset.mem_filter.1 hm
    refine ⟨m, ?_, hd, k - m ^ 2 / (4 * P), ?_⟩
    · rintro rfl; exact h0 (by simp)
    · rw [key m, Int.cast_sub]; ring

end QOU.Mass.AndersenMistegard
