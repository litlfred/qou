import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Data.Matrix.Mul
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.NatAntidiagonal

/-!
# Truncated power series as Toeplitz matrices

For any ring `A`, `toeplitz N : A⟦X⟧ →+* Matrix (Fin N) (Fin N) A` sends `Σ a_k X^k` to the upper
triangular matrix with `a_k` on the `k`-th superdiagonal. Its kernel is the ideal of series
starting at `X^N`, so its image is `A[X]/(X^N)`, and the maps for all `N` together are injective
(`eq_of_toeplitz`). When `A` is a normed algebra this puts `A[X]/(X^N)` inside a normed algebra.
-/

namespace PowerSeries

open Finset

variable {A : Type*} [Ring A]

/-- `Σ a_k X^k ↦` the matrix with `a_k` on the `k`-th superdiagonal. -/
noncomputable def toeplitz (N : ℕ) : A⟦X⟧ →+* Matrix (Fin N) (Fin N) A where
  toFun f := Matrix.of fun i j => if i ≤ j then coeff (j - i : ℕ) f else 0
  map_one' := by
    ext i j
    rw [Matrix.of_apply, Matrix.one_apply, coeff_one]
    by_cases h : i = j
    · subst h; simp
    · by_cases h' : i ≤ j
      · have : (i : ℕ) < j := lt_of_le_of_ne h' (fun e => h (Fin.ext e))
        rw [if_pos h', if_neg (by omega), if_neg h]
      · rw [if_neg h', if_neg h]
  map_zero' := by ext i j; simp
  map_add' f g := by
    ext i j
    simp only [Matrix.of_apply, Matrix.add_apply, map_add]
    split_ifs <;> simp
  map_mul' f g := by
    ext i j
    rw [Matrix.of_apply, Matrix.mul_apply]
    simp only [Matrix.of_apply]
    have hF : ∑ l : Fin N, (if i ≤ l then coeff (l - i : ℕ) f else 0) *
        (if l ≤ j then coeff (j - l : ℕ) g else 0) =
        ∑ l ∈ range N, if (i : ℕ) ≤ l ∧ l ≤ j then
          coeff (l - i) f * coeff ((j : ℕ) - l) g else 0 := by
      rw [← Fin.sum_univ_eq_sum_range (fun l => if (i : ℕ) ≤ l ∧ l ≤ j then
          coeff (l - i) f * coeff ((j : ℕ) - l) g else 0)]
      refine sum_congr rfl fun l _ => ?_
      by_cases h1 : i ≤ l <;> by_cases h2 : l ≤ j <;> simp [h1, h2]
    rw [hF, ← sum_filter]
    by_cases h : i ≤ j
    · rw [if_pos h, coeff_mul]
      have hij : (i : ℕ) ≤ j := h
      have hj := j.isLt
      refine sum_nbij' (fun p => i + p.1) (fun l => (l - i, j - l)) ?_ ?_ ?_ ?_ ?_
      · intro p hp; rw [mem_antidiagonal] at hp
        simp only [mem_filter, mem_range]; omega
      · intro l hl; simp only [mem_filter, mem_range] at hl
        rw [mem_antidiagonal]; simp only; omega
      · intro p hp; rw [mem_antidiagonal] at hp
        ext <;> simp only <;> omega
      · intro l hl; simp only [mem_filter, mem_range] at hl
        simp only; omega
      · intro p hp; rw [mem_antidiagonal] at hp
        simp only
        rw [show (i : ℕ) + p.1 - i = p.1 by omega, show (j : ℕ) - (i + p.1) = p.2 by omega]
    · rw [if_neg h]
      refine (sum_eq_zero fun l hl => ?_).symm
      simp only [mem_filter] at hl
      exact absurd (hl.2.1.trans hl.2.2) h

lemma toeplitz_apply (N : ℕ) (f : A⟦X⟧) (i j : Fin N) :
    toeplitz N f i j = if i ≤ j then coeff (j - i : ℕ) f else 0 := rfl

/-- The truncations of all orders determine a power series. -/
theorem eq_of_toeplitz {f g : A⟦X⟧} (h : ∀ N, toeplitz N f = toeplitz N g) : f = g := by
  ext k
  have := congrFun (congrFun (h (k + 1)) 0) (Fin.last k)
  simpa [toeplitz_apply] using this

/-- `toeplitz N` only sees the coefficients below `N`. -/
lemma toeplitz_congr {N : ℕ} {f g : A⟦X⟧} (h : ∀ k < N, coeff k f = coeff k g) :
    toeplitz N f = toeplitz N g := by
  ext i j
  rw [toeplitz_apply, toeplitz_apply]
  split_ifs
  · exact h _ (by have := j.isLt; omega)
  · rfl

end PowerSeries
