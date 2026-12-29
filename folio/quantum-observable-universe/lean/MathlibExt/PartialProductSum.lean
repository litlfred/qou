import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Tactic.Linarith

/-!
# Sums of partial products

`∑_{k<N} ∏_{j<k} f j` over an ordered commutative ring, when the factors have prescribed signs and
sizes: the sum is as large as its largest partial product. Used for the colored Jones polynomial of
the figure-eight knot at roots of unity and near them.
-/

set_option autoImplicit false

namespace MathlibExt.PartialProductSum

variable {R : Type*} [CommRing R]

/-- `1 + f k + f k f (k+1) + ⋯`, with `n` terms. -/
def tail (f : ℕ → R) : ℕ → ℕ → R
  | 0, _ => 0
  | n + 1, k => 1 + f k * tail f n (k + 1)

/-- A sum of partial products, cut at `m`. -/
theorem sum_prod_eq (f : ℕ → R) (n m : ℕ) :
    ∑ k ∈ Finset.range (m + n), ∏ j ∈ Finset.range k, f j =
      ∑ k ∈ Finset.range m, ∏ j ∈ Finset.range k, f j +
        (∏ j ∈ Finset.range m, f j) * tail f n m := by
  induction n generalizing m with
  | zero => simp [tail]
  | succ n ih =>
    rw [show m + (n + 1) = (m + 1) + n by ring, ih, Finset.sum_range_succ, Finset.prod_range_succ,
      tail]
    ring

variable [LinearOrder R] [IsStrictOrderedRing R]

theorem tail_mem {f : ℕ → R} {m₂ N : ℕ} (h : ∀ j, m₂ ≤ j → j < N → -1 ≤ f j ∧ f j ≤ 0) :
    ∀ n k : ℕ, m₂ ≤ k → k + n ≤ N → 0 ≤ tail f n k ∧ tail f n k ≤ 1
  | 0, _, _, _ => by simp [tail]
  | n + 1, k, hk, hn => by
    obtain ⟨h1, h2⟩ := tail_mem h n (k + 1) (by omega) (by omega)
    obtain ⟨h3, h4⟩ := h k hk (by omega)
    rw [tail]
    constructor <;> nlinarith

theorem tail_nonneg {f : ℕ → R} {m m₂ N : ℕ} (h0 : ∀ j, m ≤ j → j < m₂ → 0 ≤ f j)
    (h : ∀ j, m₂ ≤ j → j < N → -1 ≤ f j ∧ f j ≤ 0) :
    ∀ n k : ℕ, m ≤ k → k + n ≤ N → 0 ≤ tail f n k
  | 0, _, _, _ => by simp [tail]
  | n + 1, k, hk, hn => by
    rcases lt_or_ge k m₂ with hk2 | hk2
    · rw [tail]
      have := mul_nonneg (h0 k hk hk2) (tail_nonneg h0 h n (k + 1) (by omega) (by omega))
      linarith
    · exact (tail_mem h (n + 1) k hk2 hn).1

theorem prod_le_tail {f : ℕ → R} {m m₂ N K : ℕ} (h0 : ∀ j, m ≤ j → j < m₂ → 0 ≤ f j)
    (h : ∀ j, m₂ ≤ j → j < N → -1 ≤ f j ∧ f j ≤ 0) (hK : K < m₂) :
    ∀ n k : ℕ, m ≤ k → k ≤ K → k + n = N → K < N → ∏ j ∈ Finset.Ico k K, f j ≤ tail f n k
  | 0, _, _, _, _, _ => by omega
  | n + 1, k, hk, hkK, hn, hKN => by
    rw [tail]
    have hf := h0 k hk (by omega)
    rcases hkK.eq_or_lt with rfl | hlt
    · rw [Finset.Ico_self, Finset.prod_empty]
      have := mul_nonneg hf (tail_nonneg h0 h n (k + 1) (by omega) (by omega))
      linarith
    · rw [Finset.prod_eq_prod_Ico_succ_bot hlt]
      have := mul_le_mul_of_nonneg_left
        (prod_le_tail h0 h hK n (k + 1) (by omega) (by omega) (by omega) hKN) hf
      linarith

/-- **A lower bound for a sum of partial products.** The first factors have absolute value at most
`1`, the factors from `m` to `m₂` are nonnegative, and the last ones are in `[-1, 0]`; then no
partial product with index `K < m₂` is cancelled. -/
theorem prod_sub_le_abs_sum {f : ℕ → R} {m m₂ N K : ℕ} (h1 : ∀ j < m, |f j| ≤ 1)
    (h0 : ∀ j, m ≤ j → j < m₂ → 0 ≤ f j) (h : ∀ j, m₂ ≤ j → j < N → -1 ≤ f j ∧ f j ≤ 0)
    (hK : K < m₂) (hmK : m ≤ K) (hKN : K < N) :
    |∏ j ∈ Finset.range K, f j| - m ≤ |∑ k ∈ Finset.range N, ∏ j ∈ Finset.range k, f j| := by
  have e : N = m + (N - m) := by omega
  have h2 := prod_le_tail h0 h hK (N - m) m le_rfl hmK (by omega) hKN
  have h3 : 0 ≤ ∏ j ∈ Finset.Ico m K, f j := Finset.prod_nonneg fun j hj => by
    obtain ⟨a, b⟩ := Finset.mem_Ico.1 hj
    exact h0 j a (by omega)
  have h4 : |∑ k ∈ Finset.range m, ∏ j ∈ Finset.range k, f j| ≤ m := by
    refine (Finset.abs_sum_le_sum_abs _ _).trans ((Finset.sum_le_card_nsmul _ _ 1 ?_).trans ?_)
    · intro k hk
      rw [Finset.abs_prod]
      exact Finset.prod_le_one₀ (fun _ _ => abs_nonneg _) fun j hj =>
        h1 j ((Finset.mem_range.1 hj).trans (Finset.mem_range.1 hk))
    · simp
  rw [e, sum_prod_eq, ← Finset.prod_range_mul_prod_Ico f hmK, abs_mul, abs_of_nonneg h3]
  set S := ∑ k ∈ Finset.range m, ∏ j ∈ Finset.range k, f j
  set P := ∏ j ∈ Finset.range m, f j
  have h5 : |P * tail f (N - m) m| = |P| * tail f (N - m) m := by
    rw [abs_mul, abs_of_nonneg (h3.trans h2)]
  have h6 := mul_le_mul_of_nonneg_left h2 (abs_nonneg P)
  have h7 := abs_sub_abs_le_abs_sub (P * tail f (N - m) m) (-S)
  rw [abs_neg, sub_neg_eq_add, add_comm (P * _)] at h7
  linarith

/-- **An upper bound for a sum of partial products**, when the factors have absolute value at least
`1` exactly between `k₁` and `K`. -/
theorem abs_sum_le {f : ℕ → R} {k₁ N K : ℕ} (h1 : ∀ j < k₁, |f j| ≤ 1)
    (h2 : ∀ j, k₁ ≤ j → j < K → 1 ≤ |f j|) (h3 : ∀ j, K ≤ j → j < N → |f j| ≤ 1) :
    |∑ k ∈ Finset.range N, ∏ j ∈ Finset.range k, f j| ≤
      N * (1 + |∏ j ∈ Finset.range K, f j|) := by
  refine (Finset.abs_sum_le_sum_abs _ _).trans ((Finset.sum_le_card_nsmul _ _
    (1 + |∏ j ∈ Finset.range K, f j|) fun k hk => ?_).trans (by simp))
  have hkN := Finset.mem_range.1 hk
  have hP := abs_nonneg (∏ j ∈ Finset.range K, f j)
  rcases le_total k k₁ with h | h
  · rw [Finset.abs_prod]
    have := Finset.prod_le_one₀ (s := Finset.range k) (f := fun j => |f j|)
      (fun _ _ => abs_nonneg _) fun j hj => h1 j ((Finset.mem_range.1 hj).trans_le h)
    linarith
  · suffices |∏ j ∈ Finset.range k, f j| ≤ |∏ j ∈ Finset.range K, f j| by linarith
    rcases le_total k K with h' | h'
    · rw [← Finset.prod_range_mul_prod_Ico f h', abs_mul]
      refine le_mul_of_one_le_right (abs_nonneg _) ?_
      rw [Finset.abs_prod]
      refine Finset.prod_induction _ (fun x => 1 ≤ x)
        (fun a b ha hb => one_le_mul_of_one_le_of_one_le ha hb)
        le_rfl fun j hj => ?_
      obtain ⟨a, b⟩ := Finset.mem_Ico.1 hj
      exact h2 j (h.trans a) b
    · rw [← Finset.prod_range_mul_prod_Ico f h', abs_mul]
      refine mul_le_of_le_one_right (abs_nonneg _) ?_
      rw [Finset.abs_prod]
      exact Finset.prod_le_one₀ (fun _ _ => abs_nonneg _) fun j hj => by
        obtain ⟨a, b⟩ := Finset.mem_Ico.1 hj
        exact h3 j a (by omega)

end MathlibExt.PartialProductSum
