import MathlibExt.JacobiTripleProduct
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Tactic.LinearCombination

/-!
# Habiro's polynomials in the twist eigenbasis (Masbaum 2003, Theorem 3.2, algebraic core)
-/

namespace QOU.Masbaum

open Finset MathlibExt.JacobiTripleProduct

variable {R : Type*} [CommRing R] (a : Rˣ)

/-- `a^m` for an integer exponent, as an element of `R`. -/
def P (m : ℤ) : R := ((a ^ m : Rˣ) : R)

theorem P_add (m n : ℤ) : P a m * P a n = P a (m + n) := by
  simp only [P, ← Units.val_mul, zpow_add]

theorem P_congr {m n : ℤ} (h : m = n) : P a m = P a n := by rw [h]

@[simp] theorem P_zero : P a 0 = 1 := by simp [P]

theorem P_nat (n : ℕ) : P a n = (a : R) ^ n := by simp [P]

/-- The balanced Gaussian binomial `a^{-j(N-j)} [N choose j]_{a²}`. -/
def G (N j : ℕ) : R := P a (-((j : ℤ) * ((N : ℤ) - j))) * qBinom ((a : R) ^ 2) N j

theorem qBinom_succ_succ' (p : R) : ∀ n k : ℕ, k ≤ n →
    qBinom p (n + 1) (k + 1) = p ^ (n - k) * qBinom p n k + qBinom p n (k + 1)
  | 0, 0, _ => by simp [qBinom]
  | n + 1, 0, _ => by
    have ih := qBinom_succ_succ' p n 0 (Nat.zero_le _)
    simp only [qBinom, Nat.sub_zero, pow_one, zero_add] at ih ⊢
    rw [qBinom_zero_right] at ih ⊢
    linear_combination p * ih
  | n + 1, k + 1, hk => by
    rcases Nat.lt_or_ge k n with hlt | hge
    · obtain ⟨d, rfl⟩ : ∃ d, n = k + 1 + d := ⟨n - (k + 1), by omega⟩
      have ih1 := qBinom_succ_succ' p (k + 1 + d) k (by omega)
      have ih2 := qBinom_succ_succ' p (k + 1 + d) (k + 1) (by omega)
      rw [show k + 1 + d - k = d + 1 by omega] at ih1
      rw [show k + 1 + d - (k + 1) = d by omega] at ih2
      rw [show k + 1 + d + 1 - (k + 1) = d + 1 by omega]
      have e1 : qBinom p (k + 1 + d + 1) (k + 1)
          = qBinom p (k + 1 + d) k + p ^ (k + 1) * qBinom p (k + 1 + d) (k + 1) := rfl
      have e2 : qBinom p (k + 1 + d + 1) (k + 1 + 1)
          = qBinom p (k + 1 + d) (k + 1) + p ^ (k + 1 + 1) * qBinom p (k + 1 + d) (k + 1 + 1) := rfl
      have e3 : qBinom p (k + 1 + d + 1 + 1) (k + 1 + 1)
          = qBinom p (k + 1 + d + 1) (k + 1) + p ^ (k + 1 + 1) * qBinom p (k + 1 + d + 1) (k + 1 + 1) :=
        rfl
      rw [e3, e1, e2]
      rw [e1] at ih1
      rw [e2] at ih2
      linear_combination ih1 + p ^ (k + 2) * ih2
    · have hkn : k = n := by omega
      subst hkn
      simp [qBinom_self, qBinom_of_lt p (show k + 1 < k + 1 + 1 by omega)]

/-- Pascal's rule, first form. -/
theorem G_succ_succ (N j : ℕ) :
    G a (N + 1) (j + 1) = P a (-((N : ℤ) - j)) * G a N j + P a ((j : ℤ) + 1) * G a N (j + 1) := by
  have hq : qBinom ((a : R) ^ 2) (N + 1) (j + 1)
      = qBinom ((a : R) ^ 2) N j + ((a : R) ^ 2) ^ (j + 1) * qBinom ((a : R) ^ 2) N (j + 1) := rfl
  have hp : ((a : R) ^ 2) ^ (j + 1) = P a (2 * ((j : ℤ) + 1)) := by
    rw [← pow_mul, ← P_nat]; apply P_congr; push_cast; ring
  have h1 : P a (-(((j + 1 : ℕ) : ℤ) * (((N + 1 : ℕ) : ℤ) - ((j + 1 : ℕ) : ℤ))))
      = P a (-((N : ℤ) - j)) * P a (-((j : ℤ) * ((N : ℤ) - j))) := by
    rw [P_add]; apply P_congr; push_cast; ring
  have h2 : P a (-(((j + 1 : ℕ) : ℤ) * (((N + 1 : ℕ) : ℤ) - ((j + 1 : ℕ) : ℤ)))) * P a (2 * ((j : ℤ) + 1))
      = P a ((j : ℤ) + 1) * P a (-(((j + 1 : ℕ) : ℤ) * ((N : ℤ) - ((j + 1 : ℕ) : ℤ)))) := by
    rw [P_add, P_add]; apply P_congr; push_cast; ring
  unfold G
  rw [hq, hp]
  linear_combination (qBinom ((a : R) ^ 2) N j) * h1 + (qBinom ((a : R) ^ 2) N (j + 1)) * h2

/-- Pascal's rule, second form. -/
theorem G_succ_succ' (N j : ℕ) :
    G a (N + 1) (j + 1) = P a ((N : ℤ) - j) * G a N j + P a (-((j : ℤ) + 1)) * G a N (j + 1) := by
  rcases Nat.lt_or_ge N j with hlt | hle
  · simp [G, qBinom_of_lt _ hlt, qBinom_of_lt _ (show N < j + 1 by omega),
      qBinom_of_lt _ (show N + 1 < j + 1 by omega)]
  have hq := qBinom_succ_succ' ((a : R) ^ 2) N j hle
  have hp : ((a : R) ^ 2) ^ (N - j) = P a (2 * ((N : ℤ) - j)) := by
    rw [← pow_mul, ← P_nat]; apply P_congr; push_cast [hle]; ring
  have h1 : P a (-(((j + 1 : ℕ) : ℤ) * (((N + 1 : ℕ) : ℤ) - ((j + 1 : ℕ) : ℤ)))) * P a (2 * ((N : ℤ) - j))
      = P a ((N : ℤ) - j) * P a (-((j : ℤ) * ((N : ℤ) - j))) := by
    rw [P_add, P_add]; apply P_congr; push_cast; ring
  have h2 : P a (-(((j + 1 : ℕ) : ℤ) * (((N + 1 : ℕ) : ℤ) - ((j + 1 : ℕ) : ℤ))))
      = P a (-((j : ℤ) + 1)) * P a (-(((j + 1 : ℕ) : ℤ) * ((N : ℤ) - ((j + 1 : ℕ) : ℤ)))) := by
    rw [P_add]; apply P_congr; push_cast; ring
  unfold G
  rw [hq, hp]
  linear_combination (qBinom ((a : R) ^ 2) N j) * h1 + (qBinom ((a : R) ^ 2) N (j + 1)) * h2

@[simp] theorem G_zero_right (N : ℕ) : G a N 0 = 1 := by simp [G, qBinom_zero_right]

@[simp] theorem G_self (N : ℕ) : G a N N = 1 := by simp [G, qBinom_self]

theorem G_of_lt {N j : ℕ} (h : N < j) : G a N j = 0 := by simp [G, qBinom_of_lt _ h]

/-- Symmetry `G N j = G N (N − j)`. -/
theorem G_symm : ∀ N j k : ℕ, j + k = N → G a N j = G a N k
  | 0, 0, 0, _ => rfl
  | 0, _ + 1, _, h => by omega
  | 0, 0, _ + 1, h => by omega
  | N + 1, 0, k, h => by
    have : k = N + 1 := by omega
    subst this; simp
  | N + 1, j + 1, 0, h => by
    have : j = N := by omega
    subst this; simp
  | N + 1, j + 1, k + 1, h => by
    have ih1 := G_symm N j (k + 1) (by omega)
    have ih2 := G_symm N (j + 1) k (by omega)
    rw [G_succ_succ, G_succ_succ', ih1, ih2,
      P_congr a (show -((N : ℤ) - j) = -((k : ℤ) + 1) by omega),
      P_congr a (show ((j : ℤ) + 1) = (N : ℤ) - k by omega)]
    ring

/-- The three-term relation `G(N+2, j+2) = G(N, j+2) + G(N, j) + (a^{N+1} + a^{-(N+1)}) G(N, j+1)`. -/
theorem G_three_term (N j : ℕ) :
    G a (N + 2) (j + 2)
      = G a N (j + 2) + G a N j + (P a ((N : ℤ) + 1) + P a (-((N : ℤ) + 1))) * G a N (j + 1) := by
  have p2 := G_succ_succ' a (N + 1) (j + 1)
  have q1 := G_succ_succ a N j
  have q2 := G_succ_succ a N (j + 1)
  have k1 : P a (((N + 1 : ℕ) : ℤ) - ((j + 1 : ℕ) : ℤ)) * P a (-((N : ℤ) - j)) = 1 := by
    rw [P_add, ← P_zero a]; apply P_congr; push_cast; ring
  have k2 : P a (((N + 1 : ℕ) : ℤ) - ((j + 1 : ℕ) : ℤ)) * P a ((j : ℤ) + 1) = P a ((N : ℤ) + 1) := by
    rw [P_add]; apply P_congr; push_cast; ring
  have k3 : P a (-(((j + 1 : ℕ) : ℤ) + 1)) * P a (-((N : ℤ) - ((j + 1 : ℕ) : ℤ)))
      = P a (-((N : ℤ) + 1)) := by
    rw [P_add]; apply P_congr; push_cast; ring
  have k4 : P a (-(((j + 1 : ℕ) : ℤ) + 1)) * P a (((j + 1 : ℕ) : ℤ) + 1) = 1 := by
    rw [P_add, ← P_zero a]; apply P_congr; ring
  rw [show N + 2 = N + 1 + 1 from rfl, show j + 2 = j + 1 + 1 from rfl, p2, q1, q2]
  linear_combination (G a N j) * k1 + (G a N (j + 1)) * k2 + (G a N (j + 1)) * k3
    + (G a N (j + 1 + 1)) * k4

end QOU.Masbaum
