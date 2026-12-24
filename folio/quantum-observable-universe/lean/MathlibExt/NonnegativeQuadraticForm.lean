/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Tactic.FinCases
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

set_option autoImplicit false

/-!
# Quadratic forms with unit diagonal and nonnegative entries

`quad C s = ∑ C i j s_i s_j` over an ordered commutative ring. On nonnegative vectors it is at least `∑ s_i ^ 2`
(`le_quad`). `drop C k` is the array without the index `k`.
-/

namespace MathlibExt.OrthantGaussian

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {n : ℕ} {C : Fin n → Fin n → R} {s : Fin n → R}

/-- the quadratic form -/
def quad {n : ℕ} (C : Fin n → Fin n → R) (s : Fin n → R) : R := ∑ i, ∑ j, C i j * (s i * s j)

/-- symmetric, unit diagonal, nonnegative entries -/
structure Unital {n : ℕ} (C : Fin n → Fin n → R) : Prop where
  symm : ∀ i j, C i j = C j i
  diag : ∀ i, C i i = 1
  nonneg : ∀ i j, 0 ≤ C i j

/-- the array without the index `k` -/
def drop {n : ℕ} (C : Fin (n + 1) → Fin (n + 1) → R) (k : Fin (n + 1)) : Fin n → Fin n → R :=
  fun i j => C (k.succAbove i) (k.succAbove j)

theorem Unital.drop {n : ℕ} {C : Fin (n + 1) → Fin (n + 1) → R} (h : Unital C) (k : Fin (n + 1)) :
    Unital (OrthantGaussian.drop C k) := ⟨fun _ _ => h.symm _ _, fun _ => h.diag _, fun _ _ => h.nonneg _ _⟩

theorem le_quad (h : Unital C) (hs : ∀ i, 0 ≤ s i) : ∑ i, s i ^ 2 ≤ quad C s := by
  refine Finset.sum_le_sum fun i _ => ?_
  have := Finset.single_le_sum (f := fun j => C i j * (s i * s j)) (fun j _ => mul_nonneg (h.nonneg i j) (mul_nonneg (hs i) (hs j)))
    (Finset.mem_univ i)
  simp only [h.diag, one_mul] at this
  rw [sq]; exact this

theorem one_le_term (s : Fin n → R) (i : Fin n) : 1 ≤ 1 + s i ^ 2 := by linarith [sq_nonneg (s i)]

theorem one_le_prod_finset (s : Fin n → R) (P : Finset (Fin n)) : 1 ≤ ∏ i ∈ P, (1 + s i ^ 2) :=
  Finset.prod_induction _ (fun t : R => 1 ≤ t) (fun _ _ => one_le_mul_of_one_le_of_one_le) le_rfl fun i _ => one_le_term s i

theorem prod_le_prod_univ (s : Fin n → R) (P : Finset (Fin n)) : ∏ i ∈ P, (1 + s i ^ 2) ≤ ∏ i, (1 + s i ^ 2) := by
  rw [← Finset.prod_sdiff (Finset.subset_univ P)]
  exact le_mul_of_one_le_left (zero_le_one.trans (one_le_prod_finset s P)) (one_le_prod_finset s _)

theorem one_le_prod (s : Fin n → R) : 1 ≤ ∏ i, (1 + s i ^ 2) := one_le_prod_finset s _

theorem abs_le_prod (s : Fin n → R) (i : Fin n) : |s i| ≤ ∏ i, (1 + s i ^ 2) := by
  have h := prod_le_prod_univ s {i}
  rw [Finset.prod_singleton] at h
  refine le_trans ?_ h
  rw [abs_le]; constructor <;> nlinarith [sq_nonneg (s i - 1), sq_nonneg (s i + 1)]

theorem abs_mul_le_prod (s : Fin n → R) (i j : Fin n) : |s i * s j| ≤ ∏ i, (1 + s i ^ 2) := by
  rcases eq_or_ne i j with rfl | e
  · have h := prod_le_prod_univ s {i}
    rw [Finset.prod_singleton] at h
    refine le_trans ?_ h
    rw [abs_of_nonneg (mul_self_nonneg _)]; nlinarith
  · have h := prod_le_prod_univ s {i, j}
    rw [Finset.prod_pair e] at h
    refine le_trans ?_ h
    rw [abs_mul]
    have := sq_abs (s i); have := sq_abs (s j)
    have a := abs_nonneg (s i); have b := abs_nonneg (s j)
    have h1 : |s i| ≤ 1 + s i ^ 2 := by nlinarith [sq_nonneg (|s i| - 1)]
    have h2 : |s j| ≤ 1 + s j ^ 2 := by nlinarith [sq_nonneg (|s j| - 1)]
    exact mul_le_mul h1 h2 b (by positivity)


omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem quad_insert_zero (C : Fin (n + 1) → Fin (n + 1) → R) (k : Fin (n + 1)) (y : Fin n → R) :
    quad C (k.insertNth 0 y) = quad (drop C k) y := by
  unfold quad drop
  rw [Fin.sum_univ_succAbove _ k]
  simp [Fin.sum_univ_succAbove _ k]

/-- two edges with the entry `c` -/
def pair (c : R) : Fin 2 → Fin 2 → R := fun i j => if i = j then 1 else c

theorem pair_ext {C : Fin 2 → Fin 2 → R} {c : R} (h0 : C 0 0 = 1) (h1 : C 0 1 = c) (h2 : C 1 0 = c) (h3 : C 1 1 = 1) :
    C = pair c := by
  funext i j
  fin_cases i <;> fin_cases j <;> simp [pair, h0, h1, h2, h3]

theorem pair_unital {c : R} (hc : 0 ≤ c) : Unital (pair c) :=
  ⟨fun i j => by simp only [pair, eq_comm], fun i => by simp [pair], fun i j => by unfold pair; split_ifs <;> linarith⟩

end MathlibExt.OrthantGaussian
