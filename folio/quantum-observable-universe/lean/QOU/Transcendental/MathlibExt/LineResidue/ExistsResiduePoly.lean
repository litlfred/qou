/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Calculus.DSlope
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import QOU.Transcendental.MathlibExt.LineResidue.BernoulliFactorAnalyticAt
import QOU.Transcendental.MathlibExt.LineResidue.BernoulliFactorZero
import QOU.Transcendental.MathlibExt.LineResidue.Defs
import QOU.Transcendental.MathlibExt.LineResidue.ExistsTaylor
import QOU.Transcendental.MathlibExt.LineResidue.ExpMulInvOneSubExp
import QOU.Transcendental.MathlibExt.LineResidue.HasPolarPartAdd
import QOU.Transcendental.MathlibExt.LineResidue.HasPolarPartCongr
import QOU.Transcendental.MathlibExt.LineResidue.HasPolarPartConstMul
import QOU.Transcendental.MathlibExt.LineResidue.HasPolarPartMonomial
import QOU.Transcendental.MathlibExt.LineResidue.HasPolarPartOfAnalyticAt
import QOU.Transcendental.MathlibExt.LineResidue.HasPolarPartSum

/-!
# Residues along horizontal lines

Archimedean step: T3 `exists_residue_poly`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Polynomial Asymptotics
open scoped Real

namespace Complex.LineResidue

/-- **The residue of `u⁻ⁱ localFactor` is a polynomial in the level `k`** of degree at most `i - 1`, and is `1/(2k)` for `i = 0`. -/
theorem exists_residue_poly (α β : ℂ) (i : ℕ) : ∃ q : ℂ[X], q.natDegree ≤ i - 1 ∧ ∀ k : ℕ, 0 < k →
    ∃ B : ℂ[X], HasPolarPart (fun u => u⁻¹ ^ i * localFactor α β k u) 0 B ∧
      B.coeff 1 = if i = 0 then (2 * (k : ℂ))⁻¹ else q.eval (k : ℂ) := by
  obtain ⟨h, R, hR, h0, eH⟩ := exists_taylor (i + 1) (bernoulliFactor α) (bernoulliFactor_analyticAt α)
  obtain ⟨e, S, hS, e0, eE⟩ := exists_taylor (i + 1) (fun x => exp (β * x)) (by fun_prop)
  have h0 := h0 i.succ_pos
  have e0 := e0 i.succ_pos
  simp only [mul_zero, exp_zero] at e0
  rw [bernoulliFactor_zero] at h0
  set J := Finset.range (i + 1) ×ˢ Finset.range (i + 1) with hJ
  refine ⟨∑ t ∈ J, if 2 * t.1 + t.2 = i then C (e t.1 * h t.2) * X ^ (t.1 + t.2 - 1) else 0, ?_, fun k hk => ?_⟩
  · refine natDegree_sum_le_of_forall_le _ _ fun t _ => ?_
    split_ifs with ht
    · exact (natDegree_C_mul_X_pow_le _ _).trans (by omega)
    · simp
  have hk0 : (k : ℂ) ≠ 0 := by exact_mod_cast hk.ne'
  choose B hB hB1 using hasPolarPart_monomial
  -- the finite part
  have hfin := HasPolarPart.sum (p := 0) J (f := fun t u => ((k : ℂ)⁻¹ * (e t.1 * k ^ t.1 * (h t.2 * k ^ t.2))) * (u ^ (2 * t.1 + t.2) * u⁻¹ ^ (i + 1)))
    (A := fun t => C ((k : ℂ)⁻¹ * (e t.1 * k ^ t.1 * (h t.2 * k ^ t.2))) * B (2 * t.1 + t.2) (i + 1))
    (fun t _ => (hB _ _).const_mul _)
  -- the analytic part
  set E₀ : ℂ → ℂ := fun u => ∑ b ∈ Finset.range (i + 1), e b * (k * u ^ 2) ^ b with hE₀
  set H₀ : ℂ → ℂ := fun u => ∑ j ∈ Finset.range (i + 1), h j * (k * u) ^ j with hH₀
  have aS : AnalyticAt ℂ (fun u : ℂ => S (k * u ^ 2)) 0 :=
    AnalyticAt.comp' (f := fun u : ℂ => (k:ℂ) * u ^ 2) (by simpa using hS) (by fun_prop)
  have aR : AnalyticAt ℂ (fun u : ℂ => R (k * u)) 0 :=
    AnalyticAt.comp' (f := fun u : ℂ => (k:ℂ) * u) (by simpa using hR) (by fun_prop)
  have aE₀ : AnalyticAt ℂ E₀ 0 := by rw [hE₀]; fun_prop
  have aH₀ : AnalyticAt ℂ H₀ 0 := by rw [hH₀]; fun_prop
  have hrem : HasPolarPart (fun u => (k : ℂ)⁻¹ * (E₀ u * (k ^ (i + 1) * R (k * u)) + k ^ (i + 1) * u ^ (i + 1) * S (k * u ^ 2) * (H₀ u + (k * u) ^ (i + 1) * R (k * u)))) 0 0 := by
    refine HasPolarPart.of_analyticAt (analyticAt_const.mul ((aE₀.mul (analyticAt_const.mul aR)).add
      (((by fun_prop : AnalyticAt ℂ (fun u : ℂ => (k:ℂ) ^ (i + 1) * u ^ (i + 1)) 0).mul aS).mul (aH₀.add
        ((by fun_prop : AnalyticAt ℂ (fun u : ℂ => ((k:ℂ) * u) ^ (i + 1)) 0).mul aR)))))
  refine ⟨_, (hfin.add hrem).congr ?_, ?_⟩
  · filter_upwards [self_mem_nhdsWithin] with u hu
    have hu : u ≠ 0 := hu
    have hsum : ∑ t ∈ J, ((k : ℂ)⁻¹ * (e t.1 * k ^ t.1 * (h t.2 * k ^ t.2))) * (u ^ (2 * t.1 + t.2) * u⁻¹ ^ (i + 1))
        = (k : ℂ)⁻¹ * u⁻¹ ^ (i + 1) * (E₀ u * H₀ u) := by
      rw [hE₀, hH₀, hJ, Finset.sum_product]
      rw [Finset.sum_mul_sum]
      simp only [Finset.mul_sum]
      exact Finset.sum_congr rfl fun b _ => Finset.sum_congr rfl fun j _ => by
        rw [mul_pow, mul_pow, pow_add u, pow_mul u]; ring
    have h1 := exp_mul_inv_one_sub_exp α (k * u)
    have h2 := eE (k * u ^ 2)
    have h3 := eH (k * u)
    have hcan : u⁻¹ ^ (i + 1) * u ^ (i + 1) = 1 := by rw [← mul_pow, inv_mul_cancel₀ hu, one_pow]
    rw [hsum, localFactor, mul_right_comm, h1, h3, mul_inv, show β * k * u ^ 2 = β * (k * u ^ 2) by ring, h2]
    change _ * (_ * (H₀ u + _) * (E₀ u + _)) = _
    simp only [mul_pow]
    generalize E₀ u = a; generalize H₀ u = b; generalize R (k * u) = r; generalize S (k * u ^ 2) = s
    have hp : u⁻¹ ^ i * u⁻¹ = u⁻¹ ^ (i + 1) := (pow_succ _ _).symm
    generalize u⁻¹ ^ (i + 1) = v at hcan hp ⊢
    generalize hw : u ^ (i + 1) = w at hcan ⊢
    have hw2 : (u ^ 2) ^ (i + 1) = w * w := by rw [← hw]; ring
    rw [hw2]
    generalize (k : ℂ) ^ (i + 1) = K
    linear_combination ((k:ℂ)⁻¹ * (b + K * w * r) * (a + K * (w * w) * s)) * hp
      + (k:ℂ)⁻¹ * (a * K * r + K * w * s * (b + K * w * r)) * hcan
  · simp only [add_zero, finset_sum_coeff, coeff_C_mul, hB1]
    split_ifs with hi
    · subst hi
      rw [hJ]; simp [h0, e0, bernoulliFactor_zero, mul_comm]
    · rw [eval_finset_sum]
      refine Finset.sum_congr rfl fun t _ => ?_
      by_cases ht : 2 * t.1 + t.2 = i
      · rw [if_pos ht, if_pos (by omega), eval_mul, eval_C, eval_pow, eval_X]
        obtain ⟨d, hd⟩ : ∃ d, t.1 + t.2 = d + 1 := ⟨t.1 + t.2 - 1, by omega⟩
        rw [hd, Nat.add_sub_cancel]
        have : (k : ℂ) ^ t.1 * k ^ t.2 = k ^ d * k := by rw [← pow_add, hd, pow_succ]
        field_simp
        linear_combination e t.1 * h t.2 * this
      · rw [if_neg ht, if_neg (by omega)]; simp

end Complex.LineResidue
