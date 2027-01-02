import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.Algebra.Polynomial.FieldDivision
import Mathlib.Algebra.Polynomial.Roots
import QOU.Core.EdgeShareTraceAlgebra
import QOU.Transcendental.Nuclear.EdgeShare.Endpoints

/-!
# With the closed endpoint 1/2, even the count-form TF rule is no trace value

`z_D/(1/2) = 2q³/(q² + 1)` is not a monomial, so its `k/4`-th power branches at `q² = −1`.
Comparing root multiplicities over `ℂ` at a simple root of `X^(2N) + 1`
(`QOU.Core.EdgeShareTraceAlgebra.dvd_of_pow_eq`) gives `4 ∣ 4 − k`, false for `k = 1, 2, 3`.

Issue qou#12781; audit `docs/audits/2026-12-07-tf-edge-share-gluing.md`. No measured value
appears.
-/

namespace QOU.Nuclear.EdgeShareTraceNoGo

open Polynomial

/-- **The count-form TF rule with the closed endpoint `1/2` is no rational function of
`q^(1/N)`** for `k = 1, 2, 3` closed cells of the four. -/
theorem tf_count_half_not_rational {N : ℕ} (hN : 0 < N) {k : ℕ} (hk1 : 1 ≤ k) (hk3 : k ≤ 3) :
    ¬ ∃ P Q : ℝ[X], Q ≠ 0 ∧ ∀ s : ℝ, 0 < s →
      Real.rpow (zD (s ^ N)) (1 - (k : ℝ) / 4) * Real.rpow (1 / 2) ((k : ℝ) / 4) * Q.eval s =
        P.eval s := by
  rintro ⟨P, Q, hQ, hPQ⟩
  simp only [Real.rpow_eq_pow] at hPQ
  have poly_eq_of_pos : ∀ {p q : ℝ[X]}, (∀ t : ℝ, 0 < t → p.eval t = q.eval t) → p = q :=
    fun {p q} h => eq_of_infinite_eval_eq p q ((Set.Ioi_infinite (0 : ℝ)).mono fun t ht => h t ht)
  have exists_simple_root : ∀ n : ℕ, 0 < n →
      ∃ ζ : ℂ, ζ ≠ 0 ∧ ((X : ℂ[X]) ^ n + 1).rootMultiplicity ζ = 1 := by
    intro n hn
    have hdeg : ((X : ℂ[X]) ^ n + 1).natDegree = n := by
      rw [natDegree_add_eq_left_of_natDegree_lt] <;> simp [hn]
    have hne : ((X : ℂ[X]) ^ n + 1) ≠ 0 := by
      intro h; rw [h, natDegree_zero] at hdeg; omega
    obtain ⟨ζ, hζ⟩ := IsAlgClosed.exists_root ((X : ℂ[X]) ^ n + 1)
      (by rw [degree_eq_natDegree hne, hdeg]; exact_mod_cast hn.ne')
    have hζ0 : ζ ≠ 0 := by rintro rfl; simp [zero_pow hn.ne'] at hζ
    refine ⟨ζ, hζ0, le_antisymm ?_ ((rootMultiplicity_pos hne).mpr hζ)⟩
    by_contra hlt
    have h2 := ((one_lt_rootMultiplicity_iff_isRoot (t := ζ) hne).mp (by omega)).2
    have hd : (derivative ((X : ℂ[X]) ^ n + 1)).eval ζ = (n : ℂ) * ζ ^ (n - 1) := by
      simp [derivative_X_pow]
    rw [IsRoot, hd] at h2
    rcases mul_eq_zero.mp h2 with h3 | h3
    · exact hn.ne' (by exact_mod_cast h3)
    · exact hζ0 (eq_zero_of_pow_eq_zero h3)
  -- fourth powers: P⁴ · 2^k · (X^(2N)+1)^(4−k) = X^(3N(4−k)) · Q⁴ on (0, ∞)
  have hid : P ^ 4 * (X ^ (2 * N) + 1) ^ (4 - k) * C ((2 : ℝ) ^ k) =
      Q ^ 4 * X ^ (3 * N * (4 - k)) := by
    apply poly_eq_of_pos
    intro t ht
    have h := hPQ t ht
    have hz : 0 ≤ zD (t ^ N) := by unfold zD; positivity
    have e1 : (zD (t ^ N) ^ (1 - (k : ℝ) / 4)) ^ (4 : ℕ) = zD (t ^ N) ^ (4 - k) := by
      rw [← Real.rpow_natCast, ← Real.rpow_mul hz, ← Real.rpow_natCast (zD (t ^ N)) (4 - k)]
      congr 1; push_cast [Nat.cast_sub (by omega : k ≤ 4)]; try ring
    have e2 : ((1 / 2 : ℝ) ^ ((k : ℝ) / 4)) ^ (4 : ℕ) = (1 / 2 : ℝ) ^ k := by
      rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num), ← Real.rpow_natCast (1 / 2 : ℝ) k]
      congr 1; push_cast; ring
    have h4 : (zD (t ^ N) ^ (1 - (k : ℝ) / 4) * (1 / 2 : ℝ) ^ ((k : ℝ) / 4)) ^ 4 =
        zD (t ^ N) ^ (4 - k) * (1 / 2 : ℝ) ^ k := by
      rw [mul_pow, e1, e2]
    have hP4 : P.eval t ^ 4 = zD (t ^ N) ^ (4 - k) * (1 / 2 : ℝ) ^ k * Q.eval t ^ 4 := by
      rw [← h, mul_pow, h4]
    simp only [eval_mul, eval_pow, eval_add, eval_X, eval_one, eval_C]
    rw [hP4]
    unfold zD
    have hd : (t ^ N) ^ 2 + 1 ≠ 0 := by positivity
    rw [div_pow, ← pow_mul, ← pow_mul, show 2 * N = N * 2 by ring]
    field_simp
    have h2k : (1 / 2 : ℝ) ^ k * 2 ^ k = 1 := by rw [← mul_pow]; norm_num
    linear_combination (t ^ (N * (4 - k) * 3) * eval t Q ^ 4 * (1 + t ^ (N * 2)) ^ (4 - k)) * h2k
  have hP : P ≠ 0 := by
    rintro rfl
    have h0 : Q ^ 4 * X ^ (3 * N * (4 - k)) = 0 := by rw [← hid]; simp
    rcases mul_eq_zero.mp h0 with h | h
    · exact hQ (eq_zero_of_pow_eq_zero h)
    · exact X_ne_zero (eq_zero_of_pow_eq_zero h)
  -- map to ℂ and compare root multiplicities at a simple root of X^(2N) + 1
  obtain ⟨ζ, hζ0, hζ⟩ := exists_simple_root (2 * N) (by omega)
  have hidC := congrArg (Polynomial.map (algebraMap ℝ ℂ)) hid
  simp only [Polynomial.map_mul, Polynomial.map_pow, Polynomial.map_add, Polynomial.map_X,
    Polynomial.map_one, Polynomial.map_C] at hidC
  have hF : ((X : ℂ[X]) ^ (2 * N) + 1) ≠ 0 := by
    intro h; rw [h] at hζ; simp at hζ
  have hdvd := QOU.Core.EdgeShareTraceAlgebra.dvd_of_pow_eq (P := P.map (algebraMap ℝ ℂ)) (Q := Q.map (algebraMap ℝ ℂ))
    (ζ := ζ) (e := 4 - k)
    ((Polynomial.map_ne_zero_iff (algebraMap ℝ ℂ).injective).mpr hP)
    ((Polynomial.map_ne_zero_iff (algebraMap ℝ ℂ).injective).mpr hQ) hF
    (by simp) hζ (by simp) (by simp [hζ0]) hidC
  omega

end QOU.Nuclear.EdgeShareTraceNoGo
