import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Order.Chebyshev
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# Three positivity lemmas over an ordered commutative ring

Tools for the Pimsner–Popa inequality (`MathlibExt.PimsnerPopa.Inequality`), without square roots,
division or limits. Where a field would divide, a positive multiple `c` is carried along.

* `sq_sum_le_sum_mul_sum`: Cauchy–Schwarz in the form `(Σ r)² ≤ (Σ f)(Σ g)` when `r² ≤ f g`.
* `orthogonalise`: Gram–Schmidt. A sum `Σ_x X_x Y_xᵀ` of `n` rank-one arrays is, up to `c > 0`,
  a sum `Σ_x X'_x Y'_xᵀ` with the `X'_x` pairwise orthogonal.
* `kernel_factor`: a symmetric positive semidefinite kernel is, up to `c > 0`, a sum of squares with
  nonnegative weights (completing the square, one index at a time).
-/

namespace MathlibExt.PimsnerPopa

open Finset

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Cauchy–Schwarz**: if `r_k² ≤ f_k g_k` with `f, g ≥ 0`, then `(Σ r)² ≤ (Σ f)(Σ g)`. -/
theorem sq_sum_le_sum_mul_sum {K : Type*} [Fintype K] (r f g : K → R) (hf : ∀ k, 0 ≤ f k)
    (hg : ∀ k, 0 ≤ g k) (h : ∀ k, r k ^ 2 ≤ f k * g k) :
    (∑ k, r k) ^ 2 ≤ (∑ k, f k) * ∑ k, g k := by
  have key : ∀ j k, 2 * (r j * r k) ≤ f j * g k + f k * g j := fun j k => by
    refine le_of_abs_le (abs_le_of_sq_le_sq ?_ ?_)
    · have h1 : (r j * r k) ^ 2 ≤ (f j * g k) * (f k * g j) := by
        calc (r j * r k) ^ 2 = r j ^ 2 * r k ^ 2 := by ring
          _ ≤ (f j * g j) * (f k * g k) :=
              mul_le_mul (h j) (h k) (sq_nonneg _) (mul_nonneg (hf j) (hg j))
          _ = _ := by ring
      nlinarith [sq_nonneg (f j * g k - f k * g j)]
    · exact add_nonneg (mul_nonneg (hf j) (hg k)) (mul_nonneg (hf k) (hg j))
  have h2 : 2 * (∑ k, r k) ^ 2 ≤ 2 * ((∑ k, f k) * ∑ k, g k) := by
    calc 2 * (∑ k, r k) ^ 2 = ∑ j, ∑ k, 2 * (r j * r k) := by
          rw [sq, sum_mul_sum]; simp only [mul_sum]
      _ ≤ ∑ j, ∑ k, (f j * g k + f k * g j) := sum_le_sum fun j _ => sum_le_sum fun k _ => key j k
      _ = _ := by
          simp only [sum_add_distrib]
          rw [sum_comm (f := fun j k => f k * g j), ← sum_mul_sum]; ring
  exact le_of_mul_le_mul_left h2 two_pos

/-- **Gram–Schmidt without division.** The last clause says that the new vectors stay in the span of
the old ones, as far as orthogonality can see. -/
theorem orthogonalise {I : Type*} [Fintype I] : ∀ (n : ℕ) (X Y : Fin n → I → R),
    ∃ (c : R) (X' Y' : Fin n → I → R), 0 < c ∧
      (∀ j i, c * ∑ x, X x j * Y x i = ∑ x, X' x j * Y' x i) ∧
      (∀ x x', x ≠ x' → ∑ j, X' x j * X' x' j = 0) ∧
      ∀ v : I → R, (∀ x, ∑ j, X x j * v j = 0) → ∀ x, ∑ j, X' x j * v j = 0
  | 0, X, Y => ⟨1, X, Y, one_pos, fun _ _ => by simp, fun x => x.elim0, fun _ h => h⟩
  | n + 1, X, Y => by
    set N := ∑ j, X 0 j * X 0 j with hN
    have hN0 : 0 ≤ N := sum_nonneg fun j _ => mul_self_nonneg _
    rcases hN0.eq_or_lt with h0 | hpos
    · have hX0 : ∀ j, X 0 j = 0 := fun j =>
        mul_self_eq_zero.1 ((sum_eq_zero_iff_of_nonneg fun j _ => mul_self_nonneg _).1 h0.symm j
          (mem_univ j))
      obtain ⟨c, X', Y', hc, h1, h2, h3⟩ := orthogonalise n (fun x => X x.succ) fun x => Y x.succ
      refine ⟨c, Fin.cons 0 X', Fin.cons 0 Y', hc, fun j i => ?_, fun x x' => ?_, fun v hv x => ?_⟩
      · rw [Fin.sum_univ_succ, Fin.sum_univ_succ, hX0]
        simp [h1]
      · refine Fin.cases ?_ (fun x => ?_) x <;> refine Fin.cases ?_ (fun x' => ?_) x' <;> intro hx
        · exact absurd rfl hx
        · simp
        · simp
        · simpa using h2 x x' fun h => hx (h ▸ rfl)
      · refine Fin.cases ?_ (fun x => ?_) x
        · simp
        · simpa using h3 v (fun x => hv x.succ) x
    · let r : Fin n → R := fun x => ∑ j, X x.succ j * X 0 j
      obtain ⟨c, X', Y', hc, h1, h2, h3⟩ := orthogonalise n
        (fun x j => N * X x.succ j - r x * X 0 j) fun x => Y x.succ
      have horth : ∀ x, ∑ j, X' x j * X 0 j = 0 := h3 (X 0) fun x => by
        simp only [sub_mul, sum_sub_distrib, mul_assoc, ← mul_sum]
        change N * r x - r x * N = 0
        ring
      refine ⟨c * N, Fin.cons (X 0) X',
        Fin.cons (fun i => c * (N * Y 0 i + ∑ x, r x * Y x.succ i)) Y',
        mul_pos hc hpos, fun j i => ?_, fun x x' => ?_, fun v hv x => ?_⟩
      · rw [Fin.sum_univ_succ, Fin.sum_univ_succ]
        simp only [Fin.cons_zero, Fin.cons_succ, ← h1]
        have e : ∑ x : Fin n, (N * X x.succ j - r x * X 0 j) * Y x.succ i
            = N * (∑ x : Fin n, X x.succ j * Y x.succ i) - X 0 j * ∑ x, r x * Y x.succ i := by
          rw [mul_sum, mul_sum, ← sum_sub_distrib]
          exact sum_congr rfl fun x _ => by ring
        rw [e]; ring
      · refine Fin.cases ?_ (fun x => ?_) x <;> refine Fin.cases ?_ (fun x' => ?_) x' <;> intro hx
        · exact absurd rfl hx
        · simp only [Fin.cons_zero, Fin.cons_succ]
          rw [← horth x']; exact sum_congr rfl fun j _ => mul_comm _ _
        · simpa using horth x
        · simpa using h2 x x' fun h => hx (h ▸ rfl)
      · refine Fin.cases ?_ (fun x => ?_) x
        · simpa using hv 0
        · simp only [Fin.cons_succ]
          refine h3 v (fun x => ?_) x
          simp only [sub_mul, sum_sub_distrib, mul_assoc, ← mul_sum, hv, mul_zero, sub_zero]

/-- **Completing the square without division.** A symmetric positive semidefinite kernel supported
on `s` is, up to a factor `c > 0`, a sum of squares with nonnegative weights. -/
theorem kernel_factor {I : Type*} [Fintype I] [DecidableEq I] (s : Finset I) :
    ∀ Z : I → I → R, (∀ p q, Z q p = Z p q) → (∀ y : I → R, 0 ≤ ∑ p, ∑ q, y p * y q * Z p q) →
      (∀ p q, p ∉ s → Z p q = 0) →
      ∃ (m : ℕ) (c : R) (d : Fin m → R) (B : Fin m → I → R), 0 < c ∧ (∀ i, 0 ≤ d i) ∧
        ∀ p q, c * Z p q = ∑ i, d i * (B i p * B i q) := by
  induction s using Finset.induction_on with
  | empty =>
    intro Z _ _ h
    exact ⟨0, 1, 0, 0, one_pos, fun i => i.elim0, fun p q => by simp [h p q]⟩
  | insert o s ho ih =>
    intro Z hsym hpos hsupp
    -- the form at `y` shifted along `o`
    have hform : ∀ (α β : R) (y : I → R), 0 ≤ α ^ 2 * (∑ p, ∑ q, y p * y q * Z p q)
        + 2 * α * β * (∑ q, Z o q * y q) + β ^ 2 * Z o o := fun α β y => by
      have h := hpos fun p => α * y p + if p = o then β else 0
      refine h.trans (le_of_eq ?_)
      have e : ∀ p q, (α * y p + if p = o then β else 0) * (α * y q + if q = o then β else 0)
            * Z p q
          = α ^ 2 * (y p * y q * Z p q) + (if q = o then α * β * (y p * Z p q) else 0)
            + (if p = o then α * β * (y q * Z p q) else 0)
            + (if p = o then (if q = o then β ^ 2 * Z p q else 0) else 0) := fun p q => by
        split_ifs <;> ring
      simp only [e, sum_add_distrib, sum_ite_irrel, sum_const_zero, sum_ite_eq', mem_univ, if_true,
        ← mul_sum]
      have e2 : ∑ p, y p * Z p o = ∑ q, Z o q * y q :=
        sum_congr rfl fun p _ => by rw [hsym o p]; ring
      have e3 : ∑ q, y q * Z o q = ∑ q, Z o q * y q := sum_congr rfl fun p _ => mul_comm _ _
      rw [e2, e3]; ring
    have hd : 0 ≤ Z o o := by simpa using hform 0 1 0
    rcases hd.eq_or_lt with h0 | hd
    · -- a zero on the diagonal forces a zero row
      have hrow : ∀ q, Z o q = 0 := fun q => by
        by_contra hne
        have h := hform (2 * Z o q ^ 2) (-(Z o q * (Z q q + 1))) fun p => if p = q then 1 else 0
        simp only [← h0, mul_ite, mul_one, mul_zero, ite_mul, one_mul, zero_mul,
          sum_ite_eq', mem_univ, if_true, add_zero] at h
        have h1 : 0 < Z o q ^ 2 := by positivity
        have h2 : 0 ≤ Z q q := by simpa using hpos fun p => if p = q then 1 else 0
        nlinarith [mul_pos h1 h1, mul_nonneg (mul_pos h1 h1).le h2]
      refine ih Z hsym hpos fun p q hp => ?_
      by_cases hpo : p = o
      · rw [hpo]; exact hrow q
      · exact hsupp p q fun h => (mem_insert.1 h).elim hpo hp
    · -- split off the square of the row at `o`
      have hpos' : ∀ y : I → R,
          0 ≤ ∑ p, ∑ q, y p * y q * (Z o o * Z p q - Z o p * Z o q) := fun y => by
        have h := hform (Z o o) (-(∑ q, Z o q * y q)) y
        have e : ∑ p, ∑ q, y p * y q * (Z o o * Z p q - Z o p * Z o q)
            = Z o o * (∑ p, ∑ q, y p * y q * Z p q) - (∑ q, Z o q * y q) ^ 2 := by
          rw [sq, sum_mul_sum, mul_sum, ← sum_sub_distrib]
          refine sum_congr rfl fun p _ => ?_
          rw [mul_sum, ← sum_sub_distrib]
          exact sum_congr rfl fun q _ => by ring
        rw [e]
        exact nonneg_of_mul_nonneg_right (a := Z o o) (h.trans (le_of_eq (by ring))) hd
      have hsupp' : ∀ p q, p ∉ s → Z o o * Z p q - Z o p * Z o q = 0 := fun p q hp => by
        by_cases hpo : p = o
        · subst hpo; ring
        · have hp' : p ∉ insert o s := fun h => (mem_insert.1 h).elim hpo hp
          rw [hsupp p q hp', ← hsym o p, hsupp p o hp']; ring
      obtain ⟨m, c, d, B, hc, hd', hB⟩ := ih (fun p q => Z o o * Z p q - Z o p * Z o q)
        (fun p q => by simp only [hsym p q]; ring) hpos' hsupp'
      refine ⟨m + 1, c * Z o o, Fin.cons c d, Fin.cons (Z o) B, mul_pos hc hd, fun i => ?_,
        fun p q => ?_⟩
      · refine Fin.cases ?_ (fun i => ?_) i
        · exact hc.le
        · simpa using hd' i
      · rw [Fin.sum_univ_succ]
        simp only [Fin.cons_zero, Fin.cons_succ, ← hB]
        ring

end MathlibExt.PimsnerPopa
