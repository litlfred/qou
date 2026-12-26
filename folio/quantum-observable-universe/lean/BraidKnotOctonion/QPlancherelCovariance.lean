import BraidKnotOctonion.QPlancherelRowVariance

/-!
# The covariance `δᵢⱼ pᵢ - pᵢ pⱼ`

Write `pᵢ = (1 - q) qⁱ`, `i < k`. The variance of `∑ tᵢ (λᵢ - n pᵢ)` is the quadratic form of the
matrix `δᵢⱼ pᵢ - pᵢ pⱼ` (`rowVar_eq_sum`). The linear map `z ↦ (∑ₐ sₐ (δₐᵢ - pᵢ) zₐ)ᵢ`, with
`sₐ² = pₐ` for `a < k` and `s_k² = q^k`, is a square root of that form (`sum_mul_gaussianMap`,
`sum_sq_centred`).
-/

set_option autoImplicit false

open Finset

namespace QOU.QPlancherelProcess

variable {R : Type*} [CommRing R]

/-- Extension by zero of a vector to a sequence. -/
def extend {k : ℕ} (t : Fin k → R) (j : ℕ) : R := if h : j < k then t ⟨j, h⟩ else 0

theorem extend_coe {k : ℕ} (t : Fin k → R) (i : Fin k) : extend t i = t i := by
  rw [extend, dif_pos i.2]

theorem sum_range_extend {k : ℕ} (F : ℕ → R) (t : Fin k → R) :
    ∑ i ∈ range k, F i * extend t i = ∑ i : Fin k, F i * t i := by
  rw [← Fin.sum_univ_eq_sum_range fun i => F i * extend t i]
  exact sum_congr rfl fun i _ => by rw [extend_coe]

/-- The variance is the quadratic form of the matrix `δᵢⱼ pᵢ - pᵢ pⱼ`. -/
theorem rowVar_eq_sum (q : R) {k : ℕ} (t : Fin k → R) :
    rowVar q k (extend t) = ∑ i : Fin k, ∑ j : Fin k, t i * t j *
      ((if i = j then letterWeight q i else 0) - letterWeight q i * letterWeight q j) := by
  have h1 : ∑ i ∈ range k, letterWeight q i * extend t i ^ 2 =
      ∑ i : Fin k, letterWeight q i * t i ^ 2 := by
    rw [← Fin.sum_univ_eq_sum_range fun i => letterWeight q i * extend t i ^ 2]
    exact sum_congr rfl fun i _ => by rw [extend_coe]
  rw [rowVar, h1, sum_range_extend, sq, sum_mul_sum, ← sum_sub_distrib]
  refine sum_congr rfl fun i _ => ?_
  simp only [mul_sub, sum_sub_distrib, mul_ite, mul_zero, sum_ite_eq, mem_univ, if_true]
  congr 1
  · ring
  · exact sum_congr rfl fun j _ => by ring

/-- The linear map `z ↦ (∑ₐ sₐ (δₐᵢ - pᵢ) zₐ)ᵢ`. -/
def gaussianMap (q : R) (s : ℕ → R) (k : ℕ) (z : Fin (k + 1) → R) (i : Fin k) : R :=
  ∑ a : Fin (k + 1), s a * ((if (a : ℕ) = i then 1 else 0) - letterWeight q i) * z a

theorem sum_mul_gaussianMap (q : R) (s : ℕ → R) {k : ℕ} (t : Fin k → R) (z : Fin (k + 1) → R) :
    ∑ i, t i * gaussianMap q s k z i =
      ∑ a : Fin (k + 1), s a * centred q k (extend t) a * z a := by
  simp only [gaussianMap, mul_sum]
  rw [sum_comm]
  refine sum_congr rfl fun a _ => ?_
  have h : centred q k (extend t) a =
      ∑ i : Fin k, t i * ((if (a : ℕ) = i then 1 else 0) - letterWeight q i) := by
    simp only [mul_sub, sum_sub_distrib]
    rw [centred, sum_range_extend, sum_congr rfl fun (i : Fin k) _ =>
      mul_comm (letterWeight q i) (t i)]
    congr 1
    split_ifs with ha
    · rw [sum_eq_single (⟨a, ha⟩ : Fin k) (fun i _ hi => by
        rw [if_neg fun e => hi (Fin.ext e.symm), mul_zero]) fun hi => (hi (mem_univ _)).elim,
        if_pos rfl, mul_one, extend, dif_pos ha]
    · exact (sum_eq_zero fun i _ => by
        rw [if_neg fun e => ha (by rw [e]; exact i.2), mul_zero]).symm
  rw [h, mul_sum, sum_mul]
  exact sum_congr rfl fun i _ => by ring

theorem sum_sq_centred {q : R} {s : ℕ → R} {k : ℕ} (hs : ∀ a, s a ^ 2 = merged q k a)
    (t : ℕ → R) : ∑ a : Fin (k + 1), (s a * centred q k t a) ^ 2 = rowVar q k t := by
  rw [← sum_merged_centred_sq,
    ← Fin.sum_univ_eq_sum_range fun a => merged q k a * centred q k t a ^ 2]
  exact sum_congr rfl fun a _ => by rw [mul_pow, hs]

theorem rowVar_mul (q : R) {k : ℕ} (s : R) (t : Fin k → R) :
    rowVar q k (extend fun i => s * t i) = s ^ 2 * rowVar q k (extend t) := by
  rw [rowVar_eq_sum, rowVar_eq_sum, mul_sum]
  refine sum_congr rfl fun i _ => ?_
  rw [mul_sum]
  exact sum_congr rfl fun j _ => by ring

end QOU.QPlancherelProcess
