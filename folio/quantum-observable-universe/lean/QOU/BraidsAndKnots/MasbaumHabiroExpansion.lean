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

/-! ## The twist eigenbasis and Habiro's even polynomials -/

open Polynomial

/-- The twist eigenbasis of the skein of the solid torus: `e₀ = 1`, `e₁ = z`,
`e_{i+2} = z e_{i+1} − e_i`. -/
noncomputable def e : ℕ → R[X]
  | 0 => 1
  | 1 => X
  | n + 2 => X * e (n + 1) - e n

theorem X_mul_e (m : ℕ) : X * (e (m + 1) : R[X]) = e (m + 2) + e m := by
  show X * e (m + 1) = (X * e (m + 1) - e m) + e m
  ring

/-- `λ_i = −(a^{i+1} + a^{−(i+1)})`, the value of `z` at which `e_i` is evaluated by the pairing. -/
def lam (i : ℕ) : R := -(P a ((i : ℤ) + 1) + P a (-((i : ℤ) + 1)))

/-- `c_n = a^{2n+2} + a^{−(2n+2)}`, so that `λ_n² = c_n + 2`. -/
def cc (n : ℕ) : R := P a (2 * (n : ℤ) + 2) + P a (-(2 * (n : ℤ) + 2))

theorem lam_sq (n : ℕ) : lam a n ^ 2 = cc a n + 2 := by
  have h1 : P a ((n : ℤ) + 1) * P a ((n : ℤ) + 1) = P a (2 * (n : ℤ) + 2) := by
    rw [P_add]; apply P_congr; ring
  have h2 : P a (-((n : ℤ) + 1)) * P a (-((n : ℤ) + 1)) = P a (-(2 * (n : ℤ) + 2)) := by
    rw [P_add]; apply P_congr; ring
  have h3 : P a ((n : ℤ) + 1) * P a (-((n : ℤ) + 1)) = 1 := by
    rw [P_add, ← P_zero a]; apply P_congr; ring
  unfold lam cc
  linear_combination h1 + h2 + 2 * h3

/-- Habiro's even polynomial `S_n = ∏_{i<n} (z² − λ_i²)`. -/
noncomputable def S (n : ℕ) : R[X] := ∏ i ∈ range n, (X ^ 2 - C (lam a i ^ 2))

/-- The coefficient of `e_{2k}` in `S_n`: `(−1)^{n+k} [2n+1 choose n+1+k]` (balanced). -/
def x (n k : ℕ) : R := (-1) ^ (n + k) * G a (2 * n + 1) (n + 1 + k)

theorem x_of_lt {n k : ℕ} (h : n < k) : x a n k = 0 := by
  rw [x, G_of_lt a (by omega), mul_zero]

theorem x_succ_succ (n k : ℕ) :
    x a (n + 1) (k + 1) = x a n k + x a n (k + 2) - cc a n * x a n (k + 1) := by
  have h := G_three_term a (2 * n + 1) (n + k + 1)
  have hc : P a (((2 * n + 1 : ℕ) : ℤ) + 1) + P a (-(((2 * n + 1 : ℕ) : ℤ) + 1)) = cc a n := by
    unfold cc
    rw [P_congr a (show ((2 * n + 1 : ℕ) : ℤ) + 1 = 2 * (n : ℤ) + 2 by push_cast; ring),
      P_congr a (show -(((2 * n + 1 : ℕ) : ℤ) + 1) = -(2 * (n : ℤ) + 2) by push_cast; ring)]
  rw [hc] at h
  unfold x
  rw [show 2 * (n + 1) + 1 = 2 * n + 1 + 2 by ring, show n + 1 + 1 + (k + 1) = n + k + 1 + 2 by ring,
    show n + 1 + k = n + k + 1 by ring, show n + 1 + (k + 2) = n + k + 1 + 2 by ring,
    show n + 1 + (k + 1) = n + k + 1 + 1 by ring, h]
  rw [show n + (k + 2) = n + k + 1 + 1 by ring, show n + (k + 1) = n + k + 1 by ring,
    pow_succ, pow_succ]
  ring

theorem x_succ_zero (n : ℕ) : x a (n + 1) 0 = x a n 1 - cc a n * x a n 0 - x a n 0 := by
  have h := G_three_term a (2 * n + 1) n
  have hs := G_symm a (2 * n + 1) n (n + 1) (by omega)
  have hc : P a (((2 * n + 1 : ℕ) : ℤ) + 1) + P a (-(((2 * n + 1 : ℕ) : ℤ) + 1)) = cc a n := by
    unfold cc
    rw [P_congr a (show ((2 * n + 1 : ℕ) : ℤ) + 1 = 2 * (n : ℤ) + 2 by push_cast; ring),
      P_congr a (show -(((2 * n + 1 : ℕ) : ℤ) + 1) = -(2 * (n : ℤ) + 2) by push_cast; ring)]
  rw [hc, hs] at h
  unfold x
  rw [show 2 * (n + 1) + 1 = 2 * n + 1 + 2 by ring, show n + 1 + 1 + 0 = n + 2 by ring,
    show n + 1 + 1 = n + 2 by ring, show n + 1 + 0 = n + 1 by ring, h, add_zero, pow_succ]
  ring

/-- `S_n`'s expansion with the `e_{2k}`, as a sum. -/
noncomputable def U (n : ℕ) : R[X] := ∑ k ∈ range (n + 1), C (x a n k) * e (2 * k)

theorem U_ext (n m : ℕ) : ∑ k ∈ range (n + 1 + m), C (x a n k) * e (2 * k) = U a n := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [← add_assoc, sum_range_succ, ih, x_of_lt a (by omega), map_zero, zero_mul, add_zero]

theorem X2_mul_e_succ (c : R) (k : ℕ) :
    (X ^ 2 - (C c + 2)) * (e (2 * (k + 1)) : R[X])
      = e (2 * (k + 2)) + e (2 * k) - C c * e (2 * (k + 1)) := by
  have h1 : X * (e (2 * k + 2) : R[X]) = e (2 * k + 3) + e (2 * k + 1) := X_mul_e _
  have h2 : X * (e (2 * k + 3) : R[X]) = e (2 * k + 4) + e (2 * k + 2) := X_mul_e _
  have h3 : X * (e (2 * k + 1) : R[X]) = e (2 * k + 2) + e (2 * k) := X_mul_e _
  rw [show 2 * (k + 1) = 2 * k + 2 by ring, show 2 * (k + 2) = 2 * k + 4 by ring]
  linear_combination X * h1 + h2 + h3

theorem X2_mul_e_zero (c : R) :
    (X ^ 2 - (C c + 2)) * (e 0 : R[X]) = e (2 * 1) - (C c + 1) * e 0 := by
  show (X ^ 2 - (C c + 2)) * 1 = (X * X - 1) - (C c + 1) * 1
  ring

theorem U_succ (n : ℕ) : (X ^ 2 - (C (cc a n) + 2)) * U a n = U a (n + 1) := by
  set c := cc a n
  have hL : U a n = ∑ k ∈ range (n + 1 + 1), C (x a n k) * e (2 * k) := (U_ext a n 1).symm
  have hR : U a (n + 1) = ∑ k ∈ range (n + 1 + 1 + 1), C (x a (n + 1) k) * e (2 * k) :=
    (U_ext a (n + 1) 1).symm
  rw [hL, hR, mul_sum, sum_range_succ', sum_range_succ' _ (n + 1 + 1)]
  have hstep : ∀ k ∈ range (n + 1), (X ^ 2 - (C c + 2)) * (C (x a n (k + 1)) * e (2 * (k + 1)))
      = C (x a n (k + 1)) * e (2 * (k + 2)) + C (x a n (k + 1)) * e (2 * k)
        - C (c * x a n (k + 1)) * e (2 * (k + 1)) := by
    intro k _
    rw [mul_left_comm, X2_mul_e_succ, map_mul]
    ring
  rw [sum_congr rfl hstep, mul_left_comm, X2_mul_e_zero]
  simp only [sum_sub_distrib, sum_add_distrib]
  have hy : ∀ k ∈ range (n + 1 + 1), C (x a (n + 1) (k + 1)) * e (2 * (k + 1))
      = C (x a n k) * e (2 * (k + 1)) + C (x a n (k + 2)) * e (2 * (k + 1))
        - C (c * x a n (k + 1)) * e (2 * (k + 1)) := by
    intro k _
    rw [x_succ_succ, map_sub, map_add, map_mul]
    ring
  rw [sum_congr rfl hy, x_succ_zero]
  simp only [sum_sub_distrib, sum_add_distrib]
  -- the shifted sums
  have hA : ∑ k ∈ range (n + 1 + 1), C (x a n k) * (e (2 * (k + 1)) : R[X])
      = ∑ k ∈ range (n + 1), C (x a n (k + 1)) * e (2 * (k + 2)) + C (x a n 0) * e (2 * 1) := by
    rw [sum_range_succ']
  have hB : ∑ k ∈ range (n + 1), C (x a n (k + 1)) * (e (2 * k) : R[X])
      = ∑ k ∈ range (n + 1 + 1), C (x a n (k + 2)) * e (2 * (k + 1)) + C (x a n 1) * e 0 := by
    rw [sum_range_succ', sum_range_succ, sum_range_succ, x_of_lt a (show n < n + 2 by omega),
      x_of_lt a (show n < n + 1 + 2 by omega)]
    simp
  have hC : ∑ k ∈ range (n + 1 + 1), C (c * x a n (k + 1)) * (e (2 * (k + 1)) : R[X])
      = ∑ k ∈ range (n + 1), C (c * x a n (k + 1)) * e (2 * (k + 1)) := by
    rw [sum_range_succ, x_of_lt a (show n < n + 1 + 1 by omega)]
    simp
  rw [hA, hB, hC, map_sub, map_sub, map_mul]
  ring

/-- **Habiro's even polynomials in the twist eigenbasis.**
`S_n = ∑_{k ≤ n} (−1)^{n+k} [2n+1 choose n−k] e_{2k}`, with the balanced Gaussian binomial in
`a = A²`. -/
theorem S_eq_U (n : ℕ) : S a n = U a n := by
  induction n with
  | zero => simp [S, U, x, e]
  | succ n ih =>
    rw [S, prod_range_succ, ← S, ih, mul_comm, lam_sq, map_add, map_ofNat C 2, U_succ]

end QOU.Masbaum
