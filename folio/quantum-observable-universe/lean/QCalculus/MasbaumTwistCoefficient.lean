import QCalculus.HabiroTailStar
import Mathlib.Algebra.BigOperators.NatAntidiagonal

/-!
# QCalculus.MasbaumTwistCoefficient — Masbaum's twist-knot coefficient as a chain sum

Bean `qou-28qh`, step P6.2b. Work in progress: the q-Chu–Vandermonde lemma behind the Bailey step.
-/

namespace QCalculus.MasbaumTwist

open Finset QOU.QBeta.HabiroTailStar

variable {R : Type*} [CommRing R] (q : R)

/-- `(q^{a+1}; q)_j = ∏_{t<j} (1 - q^{a+t+1})`. -/
def P (a j : ℕ) : R := ∏ t ∈ range j, (1 - q ^ (a + t + 1))

theorem P_zero (a : ℕ) : P q a 0 = 1 := by simp [P]

theorem P_succ (a j : ℕ) : P q a (j + 1) = (1 - q ^ (a + 1)) * P q (a + 1) j := by
  rw [P, prod_range_succ', P]
  simp only [add_zero, mul_comm]
  congr 1
  refine prod_congr rfl fun t _ => ?_
  ring_nf

/-- The summand of `F(m, c) = Σ_{i+j=m} q^{i²+ci} [i+j; i] (q^{c+i+1}; q)_j`. -/
def T (c : ℕ) (p : ℕ × ℕ) : R :=
  q ^ (p.1 ^ 2 + c * p.1) * gaussBinom q (p.1 + p.2) p.1 * P q (c + p.1) p.2

/-- `F(m, c)`. -/
def F (m c : ℕ) : R := ∑ p ∈ antidiagonal m, T q c p

/-- The `[m; i-1]` half of the Pascal split. -/
def Y1 (c : ℕ) : ℕ × ℕ → R
  | (0, _) => 0
  | (i + 1, j) => q ^ ((i + 1) ^ 2 + c * (i + 1)) * gaussBinom q (i + j) i * P q (c + i + 1) j

/-- The `q^i [m; i]` half of the Pascal split. -/
def Y2 (c : ℕ) : ℕ × ℕ → R
  | (_, 0) => 0
  | (i, j + 1) => q ^ (i ^ 2 + c * i + i) * gaussBinom q (i + j) i * P q (c + i) (j + 1)

theorem T_split (c : ℕ) : ∀ p : ℕ × ℕ, p ≠ (0, 0) → T q c p = Y1 q c p + Y2 q c p
  | (0, 0), h => absurd rfl h
  | (0, j + 1), _ => by simp [T, Y1, Y2]
  | (i + 1, 0), _ => by
      simp only [T, Y1, Y2, add_zero, gaussBinom_self, P_zero]
  | (i + 1, j + 1), _ => by
      simp only [T, Y1, Y2]
      rw [show i + 1 + (j + 1) = (i + j + 1) + 1 by ring, gaussBinom_succ_succ,
        show i + 1 + j = i + j + 1 by ring, show c + (i + 1) = c + i + 1 by ring]
      ring

theorem sum_Y1 (c m : ℕ) :
    ∑ p ∈ antidiagonal (m + 1), Y1 q c p =
      ∑ p ∈ antidiagonal m,
        q ^ ((p.1 + 1) ^ 2 + c * (p.1 + 1)) * gaussBinom q (p.1 + p.2) p.1 *
          P q (c + p.1 + 1) p.2 := by
  rw [Finset.Nat.sum_antidiagonal_succ]
  simp [Y1]

theorem sum_Y2 (c m : ℕ) :
    ∑ p ∈ antidiagonal (m + 1), Y2 q c p =
      ∑ p ∈ antidiagonal m,
        q ^ (p.1 ^ 2 + c * p.1 + p.1) * gaussBinom q (p.1 + p.2) p.1 * P q (c + p.1) (p.2 + 1) := by
  rw [Finset.Nat.sum_antidiagonal_succ']
  simp [Y2]

/-- **`F(m+1, c) = F(m, c+1)`**: the two cross terms of the Pascal split cancel. -/
theorem F_succ (m c : ℕ) : F q (m + 1) c = F q m (c + 1) := by
  rw [F, sum_congr rfl fun p hp => T_split q c p (by
    rintro rfl; simp at hp), sum_add_distrib, sum_Y1, sum_Y2, ← sum_add_distrib, F]
  refine sum_congr rfl fun p _ => ?_
  rw [T, P_succ, show c + 1 + p.1 = c + p.1 + 1 by ring]
  ring

/-- **The q-Chu–Vandermonde lemma:** `Σ_{i+j=m} q^{i²+ci} [i+j; i] (q^{c+i+1}; q)_j = 1`. -/
theorem F_eq_one : ∀ m c : ℕ, F q m c = 1
  | 0, c => by simp [F, T, P_zero]
  | m + 1, c => by rw [F_succ, F_eq_one m (c + 1)]

end QCalculus.MasbaumTwist
