/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Calculus.DSlope
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Complex
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import QOU.Transcendental.MassTheory.AndersenMistegardBorel.SurgeryDefs
import QOU.Transcendental.MathlibExt.LineResidue.Defs
import QOU.Transcendental.MathlibExt.LineResidue.DslopeSinhAnalyticAt
import QOU.Transcendental.MathlibExt.LineResidue.DslopeSinhZero
import QOU.Transcendental.MathlibExt.LineResidue.ExistsLaurent
import QOU.Transcendental.MathlibExt.LineResidue.SinhAddInt
import QOU.Transcendental.MathlibExt.LineResidue.SinhEqMulDslope

/-!
# Seifert homology spheres: the surgery sum and its expansion

Archimedean step: T3 `Phi_laurent`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace QOU.Mass.AndersenMistegard
open Complex Complex.LineResidue

variable {n : ℕ}

/-- **Laurent form at `iπm`**: order at most `n - 2`, and no pole when at least `n - 2` of the `p_j` divide `m`. -/
theorem Phi_laurent (p : Fin n → ℕ) (hp : ∀ j, p j ≠ 0) (m : ℤ) : ∃ (A : ℂ[X]) (R : ℂ → ℂ),
    A.natDegree ≤ n - 2 ∧ (n - 2 ≤ (Finset.univ.filter fun j => (p j : ℤ) ∣ m).card → A.natDegree = 0) ∧
    AnalyticAt ℂ R 0 ∧ ∀ u, u ≠ 0 → Phi p (m * π * I + u) = A.eval u⁻¹ + u * R u := by
  set D := Finset.univ.filter fun j => (p j : ℤ) ∣ m with hD
  set σ : ℂ := (((-1 : ℂ) ^ m) ^ (n - 2))⁻¹ with hσ
  have hs : ∀ u : ℂ, u ≠ 0 → (sinh (m * π * I + u) ^ (n - 2))⁻¹ = σ * (dslope sinh 0 u ^ (n - 2))⁻¹ * u⁻¹ ^ (n - 2) := fun u _ => by
    rw [sinh_add_int, sinh_eq_mul_dslope u, mul_pow, mul_pow, mul_inv, mul_inv, hσ, inv_pow]; ring
  have aσ : AnalyticAt ℂ (fun u => σ * (dslope sinh 0 u ^ (n - 2))⁻¹) 0 :=
    analyticAt_const.mul ((dslope_sinh_analyticAt.pow _).inv (by rw [Pi.pow_apply, dslope_sinh_zero]; simp))
  have as : ∀ j, AnalyticAt ℂ (fun u : ℂ => sinh ((m * π * I + u) / p j)) 0 := fun j =>
    AnalyticAt.comp (g := sinh) analyticAt_sinh (by simp only [div_eq_mul_inv]; fun_prop)
  by_cases hd : n - 2 ≤ D.card
  · -- `u ^ D.card` cancels the pole
    choose! t ht using fun j (h : j ∈ D) => (Finset.mem_filter.1 h).2
    have hj : ∀ j ∈ D, ∀ u : ℂ, sinh ((m * π * I + u) / p j) = u * ((-1) ^ (t j) * ((p j : ℂ)⁻¹ * dslope sinh 0 (u / p j))) := by
      intro j hj u
      have hpj : (p j : ℂ) ≠ 0 := Nat.cast_ne_zero.2 (hp j)
      have : (m * π * I + u) / p j = (t j : ℂ) * π * I + u / p j := by
        have hm : (m : ℂ) = p j * t j := by exact_mod_cast ht j hj
        rw [hm]; field_simp
      rw [this, sinh_add_int, sinh_eq_mul_dslope (u / p j), div_eq_mul_inv]; ring
    set φ : ℂ → ℂ := fun u => 1 / 4 * (u ^ (D.card - (n - 2)) * ((∏ j ∈ D, ((-1) ^ (t j) * ((p j : ℂ)⁻¹ * dslope sinh 0 (u / p j)))) *
      ∏ j ∈ Dᶜ, sinh ((m * π * I + u) / p j))) * (σ * (dslope sinh 0 u ^ (n - 2))⁻¹) with hφ
    have aφ : AnalyticAt ℂ φ 0 := by
      refine (analyticAt_const.mul ((by fun_prop : AnalyticAt ℂ (fun u : ℂ => u ^ (D.card - (n - 2))) 0).mul
        ((Finset.analyticAt_fun_prod _ fun j _ => analyticAt_const.mul (analyticAt_const.mul ?_)).mul
          (Finset.analyticAt_fun_prod _ fun j _ => as j)))).mul aσ
      exact AnalyticAt.comp (f := fun w : ℂ => w / p j) (by convert dslope_sinh_analyticAt using 1 <;> simp [dslope, (Complex.hasDerivAt_sinh 0).deriv])
        (by simp only [div_eq_mul_inv]; fun_prop)
    obtain ⟨A, R, h1, h2, h3⟩ := exists_laurent aφ 0
    refine ⟨A, R, h1.trans (Nat.zero_le _), fun _ => Nat.le_zero.1 h1, h2, fun u hu => ?_⟩
    rw [← h3 u hu, pow_zero, mul_one, Phi, hs u hu, ← Finset.prod_mul_prod_compl D, Finset.prod_congr rfl fun j h => hj j h u,
      Finset.prod_mul_distrib, Finset.prod_const, hφ]
    have h4 : u ^ D.card * u⁻¹ ^ (n - 2) = u ^ (D.card - (n - 2)) := by
      obtain ⟨d, h5⟩ := Nat.exists_eq_add_of_le hd
      rw [h5, Nat.add_sub_cancel_left, pow_add, mul_right_comm, ← mul_pow, mul_inv_cancel₀ hu, one_pow, one_mul]
    simp only
    rw [← h4]; ring
  · obtain ⟨A, R, h1, h2, h3⟩ := exists_laurent (φ := fun u => 1 / 4 * (∏ j, sinh ((m * π * I + u) / p j)) * (σ * (dslope sinh 0 u ^ (n - 2))⁻¹))
      ((analyticAt_const.mul (Finset.analyticAt_fun_prod _ fun j _ => as j)).mul aσ) (n - 2)
    refine ⟨A, R, h1, fun h => absurd h hd, h2, fun u hu => ?_⟩
    rw [← h3 u hu, Phi, hs u hu]; ring

end QOU.Mass.AndersenMistegard
