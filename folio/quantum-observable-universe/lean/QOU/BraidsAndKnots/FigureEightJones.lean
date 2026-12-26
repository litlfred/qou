import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The coloured Jones function of the figure eight knot and its recurrence

Over any commutative ring `k`, in `k[t;t⁻¹]`. Write `[m] = t^{2m} - t^{-2m}` (`br m`). By Habiro's formula
the coloured Jones function, multiplied by `t² - t⁻²`, is `J(n) = ∑_{j < |n|} V(n, j)` with
`V(n, j) = [n] ∏_{i=1}^{j} (t^{4n} + t^{-4n} - t^{4i} - t^{-4i}) = [n-j] ⋯ [n+j]`.

`jones_rec` is the inhomogeneous recurrence of order two. The summand telescopes with a certificate that
does not depend on the summation index: `c₁ V(n+1, j+1) + c₂ V(n-1, j+1) + c₀ V(n, j+1)
= r (V(n, j+1) - V(n, j))` (`step`). It holds for every `n ∈ ℤ`.

-- Ref: [nguyen-tran-2021] §1.3, §2.8; the operator is due to Cho and Murakami.
-/

open LaurentPolynomial Finset

namespace QOU.BraidsAndKnots.FigureEightJones

variable {k : Type*} [CommRing k]

/-- `t^{2m} - t^{-2m}`. -/
noncomputable def br (m : ℤ) : k[T;T⁻¹] := T (2 * m) - T (-(2 * m))

/-- `t^{4n} + t^{-4n} - t^{4i} - t^{-4i}`. -/
noncomputable def fac (n i : ℤ) : k[T;T⁻¹] := T (4 * n) + T (-(4 * n)) - T (4 * i) - T (-(4 * i))

theorem fac_eq (n i : ℤ) : (fac n i : k[T;T⁻¹]) = br (n - i) * br (n + i) := by
  simp only [fac, br, mul_sub, sub_mul, ← T_add]
  ring_nf

theorem br_zero : (br 0 : k[T;T⁻¹]) = 0 := by simp [br]

theorem br_neg (n : ℤ) : (br (-n) : k[T;T⁻¹]) = -br n := by
  rw [br, br, mul_neg, neg_neg, neg_sub]

/-- `V n j = (t^{2n} - t^{-2n}) ∏_{i=1}^{j} (t^{4n} + t^{-4n} - t^{4i} - t^{-4i})`. -/
noncomputable def V (n : ℤ) (j : ℕ) : k[T;T⁻¹] := br n * ∏ i ∈ range j, fac n (i + 1)

theorem V_zero (n : ℤ) : (V n 0 : k[T;T⁻¹]) = br n := by simp [V]

theorem V_succ (n : ℤ) (j : ℕ) :
    (V n (j + 1) : k[T;T⁻¹]) = V n j * (br (n - j - 1) * br (n + j + 1)) := by
  rw [V, V, prod_range_succ, ← mul_assoc, fac_eq, sub_sub, add_assoc]

theorem V_neg (n : ℤ) (j : ℕ) : (V (-n) j : k[T;T⁻¹]) = -V n j := by
  have h (i : ℤ) : (fac (-n) i : k[T;T⁻¹]) = fac n i := by
    rw [fac, fac, mul_neg, neg_neg, add_comm (T (-(4 * n)))]
  simp only [V, br_neg, h, neg_mul]

theorem V_eq_zero {n : ℤ} {j : ℕ} (h : n.natAbs ≤ j) : (V n j : k[T;T⁻¹]) = 0 := by
  rcases eq_or_ne n 0 with rfl | hn
  · rw [V, br_zero, zero_mul]
  · have h1 : n.natAbs - 1 ∈ range j := by
      rw [mem_range]; have := Int.natAbs_pos.2 hn; omega
    have h2 : (((n.natAbs - 1 : ℕ) : ℤ) + 1) = |n| := by
      have := Int.natAbs_pos.2 hn; rw [Int.abs_eq_natAbs]; omega
    rw [V, prod_eq_zero h1, mul_zero]
    rw [h2, fac]
    rcases abs_choice n with h | h <;> rw [h]
    · ring
    · simp only [mul_neg, neg_neg]; ring

theorem V_add_one (n : ℤ) (j : ℕ) :
    (V (n + 1) (j + 1) : k[T;T⁻¹]) = V n j * (br (n + j + 1) * br (n + j + 2)) := by
  induction j with
  | zero =>
    rw [V_succ, V_zero, V_zero]
    simp only [Nat.cast_zero, sub_zero, add_zero, add_sub_cancel_right, add_assoc, one_add_one_eq_two]
    ring
  | succ j ih =>
    rw [V_succ, ih, V_succ n]
    push_cast
    rw [show n + 1 - (j + 1 : ℤ) - 1 = n - j - 1 by ring,
      show n + 1 + (j + 1 : ℤ) + 1 = n + (j + 1) + 2 by ring,
      show n + (j + 1 : ℤ) + 1 = n + j + 2 by ring]
    ring

theorem V_sub_one (n : ℤ) (j : ℕ) :
    (V (n - 1) (j + 1) : k[T;T⁻¹]) = V n j * (br (n - j - 1) * br (n - j - 2)) := by
  have h := V_add_one (k := k) (-n) j
  rw [show -n + 1 = -(n - 1) by ring, V_neg, V_neg, show -n + (j : ℤ) + 1 = -(n - j - 1) by ring,
    show -n + (j : ℤ) + 2 = -(n - j - 2) by ring, br_neg, br_neg] at h
  linear_combination -h

/-- **The coloured Jones function of the figure eight knot**, multiplied by `t² - t⁻²`:
`(t^{2n} - t^{-2n}) ∑_{j < |n|} ∏_{i=1}^{j} (t^{4n} + t^{-4n} - t^{4i} - t^{-4i})`. -/
noncomputable def jones (n : ℤ) : k[T;T⁻¹] := ∑ j ∈ range n.natAbs, V n j

theorem jones_eq_sum {n : ℤ} {K : ℕ} (h : n.natAbs ≤ K) :
    (jones n : k[T;T⁻¹]) = ∑ j ∈ range K, V n j :=
  sum_subset (range_mono h) fun _ _ hj => V_eq_zero (not_lt.1 fun h => hj (mem_range.2 h))

/-- The coefficients of `L`, `L⁻¹` and `1` in the inhomogeneous recurrence, at `M = t^{2n}`. -/
noncomputable def c₁ (n : ℤ) : k[T;T⁻¹] := T (4 * n - 2) - T (-(4 * n - 2))
noncomputable def c₂ (n : ℤ) : k[T;T⁻¹] := T (4 * n + 2) - T (-(4 * n + 2))
noncomputable def c₀ (n : ℤ) : k[T;T⁻¹] := (T (4 * n) - T (-(4 * n))) *
  (-T (8 * n) - T (-(8 * n)) + T (4 * n) + T (-(4 * n)) + T 4 + T (-4))
/-- The certificate, constant in the summation index. -/
noncomputable def cert (n : ℤ) : k[T;T⁻¹] := T (-(12 * n)) - T (12 * n) +
  (T (4 * n) - T (-(4 * n))) * (T 4 + 1 + T (-4))
noncomputable def rhs (n : ℤ) : k[T;T⁻¹] := T (10 * n) + T (-(10 * n)) + T (6 * n) + T (-(6 * n))
  - (T 4 + T (-4)) * (T (2 * n) + T (-(2 * n)))

theorem step (n : ℤ) (j : ℕ) : c₁ n * V (n + 1) (j + 1) + c₂ n * V (n - 1) (j + 1) + c₀ n * V n (j + 1)
    = cert n * V n (j + 1) - (cert n * V n j : k[T;T⁻¹]) := by
  rw [V_add_one, V_sub_one, V_succ]
  have : (c₁ n * (br (n + j + 1) * br (n + j + 2)) + c₂ n * (br (n - j - 1) * br (n - j - 2))
      + c₀ n * (br (n - j - 1) * br (n + j + 1)) - cert n * (br (n - j - 1) * br (n + j + 1)) + cert n
        : k[T;T⁻¹]) = 0 := by
    simp only [c₁, c₂, c₀, cert, br, mul_add, add_mul, mul_sub, sub_mul, ← T_add, mul_one, neg_mul, mul_neg]
    ring_nf
  linear_combination V n j * this

/-- **The inhomogeneous recurrence of order two.** -/
theorem jones_rec (n : ℤ) :
    c₁ n * jones (n + 1) + c₂ n * jones (n - 1) + c₀ n * jones n = (rhs n : k[T;T⁻¹]) := by
  have h (K : ℕ) : ∑ j ∈ range (K + 1), (c₁ n * V (n + 1) j + c₂ n * V (n - 1) j + c₀ n * V n j)
      = rhs n + (cert n * V n K : k[T;T⁻¹]) := by
    induction K with
    | zero =>
      rw [sum_range_one, V_zero, V_zero, V_zero]
      simp only [c₁, c₂, c₀, cert, rhs, br, mul_add, add_mul, mul_sub, sub_mul, ← T_add, mul_one, neg_mul, mul_neg]
      ring_nf
    | succ K ih => rw [sum_range_succ, ih, step]; ring
  have h1 := h (n.natAbs + 1)
  rw [V_eq_zero (Nat.le_succ _), mul_zero, add_zero, sum_add_distrib, sum_add_distrib, ← mul_sum,
    ← mul_sum, ← mul_sum] at h1
  rw [jones_eq_sum (n := n + 1) (K := n.natAbs + 1 + 1) (by omega),
    jones_eq_sum (n := n - 1) (K := n.natAbs + 1 + 1) (by omega),
    jones_eq_sum (n := n) (K := n.natAbs + 1 + 1) (by omega), h1]

end QOU.BraidsAndKnots.FigureEightJones
