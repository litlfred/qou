import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
import QOU.Transcendental.MassTheory.FiveTwoVolume.Defs

/-!
# `poly` under the shift by one

Archimedean step: T3 poly_shift
-/

set_option autoImplicit false

namespace QOU.Mass.FiveTwoVolume

open Complex Finset

/-- `step (z + 1) poly (z + 1) = poly z - 1 - (1 - w)³/w` with `w = e^{2πiz}`: the product of all `N` factors `1 - q^{z+j}` is `1 - w`. -/
theorem poly_shift {N : ℕ} (hN : N ≠ 0) (z : ℂ) :
    step N (z + 1) * poly N (z + 1) = poly N z - 1 - (1 - cexp (2 * Real.pi * I * z)) ^ 3 * cexp (-(2 * Real.pi * I * z)) := by
  have hN' : (N : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hN
  have hp : IsPrimitiveRoot (cexp (2 * Real.pi * I / N)) N := isPrimitiveRoot_exp N hN
  have h1 : step N (z + 1) * poly N (z + 1) = ∑ l ∈ range N, ∏ j ∈ range (l + 1), step N (z + (j + 1)) := by
    rw [poly, mul_sum]
    refine sum_congr rfl fun l _ => ?_
    rw [prod_range_succ', mul_comm]
    congr 1
    · refine prod_congr rfl fun j _ => ?_
      push_cast; congr 1; ring
    · simp
  have h2 := sum_range_succ' (fun l => ∏ j ∈ range l, step N (z + (j + 1))) N
  rw [sum_range_succ, prod_range_zero] at h2
  -- the product of all factors
  have h3 : ∏ j ∈ range N, (1 - cexp (2 * Real.pi * I / N * (z + (j + 1)))) = 1 - cexp (2 * Real.pi * I * z) := by
    obtain ⟨M, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hN
    have hx : ∀ j : ℕ, cexp (2 * Real.pi * I / (M + 1 : ℕ) * (z + (j + 1))) =
        cexp (2 * Real.pi * I / (M + 1 : ℕ)) ^ (j + 1) * cexp (2 * Real.pi * I / (M + 1 : ℕ) * z) := fun j => by
      rw [← exp_nat_mul, ← exp_add]; congr 1; push_cast; ring
    have h := hp.pow_sub_pow_eq_prod_sub_mul 1 (cexp (2 * Real.pi * I / (M + 1 : ℕ) * z)) (Nat.succ_pos M)
    rw [one_pow, ← exp_nat_mul, ← mul_assoc, mul_div_cancel₀ _ hN'] at h
    rw [h]
    refine prod_nbij (fun j => cexp (2 * Real.pi * I / (M + 1 : ℕ)) ^ (j + 1)) (fun j _ => ?_) (fun a ha b hb hab => ?_) (fun ξ hξ => ?_)
      fun j _ => by rw [hx]
    · rw [Polynomial.mem_nthRootsFinset (Nat.succ_pos M), ← pow_mul, mul_comm (j + 1), pow_mul, hp.pow_eq_one, one_pow]
    · have ha := mem_range.1 (mem_coe.1 ha)
      have hb := mem_range.1 (mem_coe.1 hb)
      simp only [pow_succ] at hab
      exact hp.pow_inj ha hb (mul_right_cancel₀ (exp_ne_zero _) hab)
    · obtain ⟨i, hi, rfl⟩ := hp.eq_pow_of_pow_eq_one ((Polynomial.mem_nthRootsFinset (Nat.succ_pos M) _).1 (mem_coe.1 hξ))
      rcases i with _ | i
      · exact ⟨M, by simp, by simpa using hp.pow_eq_one⟩
      · exact ⟨i, by simp at hi ⊢; omega, rfl⟩
  have h4 : ∏ j ∈ range N, step N (z + (j + 1)) = -((1 - cexp (2 * Real.pi * I * z)) ^ 3 * cexp (-(2 * Real.pi * I * z))) := by
    unfold step
    rw [prod_mul_distrib, prod_pow, h3, prod_neg, card_range, ← exp_sum, sum_neg_distrib]
    have hs : ∀ n : ℕ, ∑ j ∈ range n, (2 * Real.pi * I / N * (z + (j + 1))) = 2 * Real.pi * I / N * (n * z + n * (n + 1) / 2) := fun n => by
      induction n with
      | zero => simp
      | succ n ih => rw [sum_range_succ, ih]; push_cast; ring
    rw [hs, show -(2 * Real.pi * I / N * (N * z + N * (N + 1) / 2)) = -(2 * Real.pi * I * z) + (-(N * (Real.pi * I)) + -(Real.pi * I)) by
      field_simp; ring, exp_add, exp_add, exp_neg (N * _), exp_nat_mul, exp_neg (Real.pi * I), exp_pi_mul_I]
    have h5 : ((-1 : ℂ) ^ N) * ((-1) ^ N)⁻¹ = 1 := mul_inv_cancel₀ (pow_ne_zero _ (by norm_num))
    linear_combination -((1 - cexp (2 * Real.pi * I * z)) ^ 3 * cexp (-(2 * Real.pi * I * z))) * h5
  rw [h4] at h2
  rw [h1]
  unfold poly
  linear_combination -h2

end QOU.Mass.FiveTwoVolume
