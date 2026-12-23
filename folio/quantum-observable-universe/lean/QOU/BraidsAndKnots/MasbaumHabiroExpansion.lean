import MathlibExt.JacobiTripleProduct
import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Algebra.Polynomial.Degree.Support
import Mathlib.Algebra.BigOperators.Intervals

/-!
# Habiro's polynomials in the twist eigenbasis, and Masbaum's Theorem 3.2

The Kauffman bracket skein module of the solid torus is `B = R[z]`, over a commutative ring `R` with
a unit `a = A²`. It has the twist eigenbasis `e_i` (`e₀ = 1`, `e₁ = z`, `e_{i+2} = z e_{i+1} − e_i`),
with twist eigenvalues `μ_i = (−1)^i A^{i²+2i}`, and the Hopf pairing satisfies
`⟨f, e_j⟩ = f(λ_j) ⟨e_j⟩`, `λ_j = −(a^{j+1} + a^{−j−1})`, `⟨e_j⟩ = (−1)^j [j+1]`
(Masbaum 2003, (2)–(4)). Habiro's polynomials are `R_n = ∏_{i<n} (z − λ_{2i})` and
`S_n = ∏_{i<n} (z² − λ_i²)`.

* `S_eq_U`: **`S_n = ∑_{k ≤ n} (−1)^{n+k} [2n+1 choose n−k] e_{2k}`**, with the balanced Gaussian
  binomial `G N j = a^{−j(N−j)} [N choose j]_{a²}`. The proof is by induction on `n`:
  multiplying by `z² − λ_n²` sends `e_{2k}` to `e_{2k+2} + e_{2k−2} − (a^{2n+2} + a^{−2n−2}) e_{2k}`
  (with `e_{−2} = −e_0`), and the coefficients obey the three-term relation `G_three_term`,
  which comes from the two Pascal rules. At `k = 0` the symmetry `G_symm` is used.
* `L n f = {1} ⟨f, S_n⟩`, written in the eigenbasis expansion of `S_n`. Because
  `e_i(λ_j) {j+1} = (−1)^i {(i+1)(j+1)}` is symmetric in `i, j` (`eval_e_mul_brace`),
  `L_n(e_i) = (−1)^i {i+1} S_n(λ_i)`, which is `0` for `i < n`. So `L_n` vanishes on every polynomial of
  degree `< n` (`L_of_natDegree_lt`): `⟨R_m, S_n⟩ = 0` for `m < n`. For `m > n` it vanishes because
  `R_m(λ_{2k}) = 0` for `k < m`. `L_Rh_self` gives `L_n(R_n) = (−1)^n {2n+1}!`.
* `masbaum_theorem_3_2`: if `ω_p = ∑_m c_m R_m` satisfies `⟨ω_p, S_n⟩ = ⟨t^p S_n⟩`, then
  `c_n (−1)^n {2n+1}! = ∑_k (−1)^{n+k} [2n+1 choose n−k] μ_{2k}^p {2k+1}`. Divided by
  `(−1)^n {2n+1}! = (−1)^n {1}^{2n+1} [2n+1]!`, this is Masbaum's formula (33):
  `c_{n,p} = (a − a^{−1})^{−2n} ∑_k (−1)^k μ_{2k}^p [2k+1] / ([n+k+1]! [n−k]!)`.

The proof here is not Masbaum's spin-network computation. It is the orthogonal-polynomial argument
of his §2, carried out with the explicit expansion of `S_n`.

The skein-theoretic input is the description of `B` above: the twist eigenvalues and the evaluation
formula for the Hopf pairing on the eigenbasis. These are its definitions here.

Base ring: generic `[CommRing R]`, `a : Rˣ`. No division.

Cited result: agt-v3-n1-p17-p#theorem:3.2 (algebraic form)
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

/-! ## The Hopf pairing with `S_n` and the twist -/

/-- `{m} = a^m − a^{−m}`. -/
def brace (m : ℕ) : R := P a m - P a (-(m : ℤ))

/-- `{m}! = {1}{2}⋯{m}`. -/
def braceFact (m : ℕ) : R := ∏ t ∈ range m, brace a (t + 1)

/-- `e_i(λ_j) · {j+1} = (−1)^i {(i+1)(j+1)}`. -/
theorem eval_e_mul_brace (j : ℕ) : ∀ i : ℕ,
    (e i : R[X]).eval (lam a j) * brace a (j + 1) = (-1) ^ i * brace a ((i + 1) * (j + 1))
  | 0 => by simp [e]
  | 1 => by
    have h1 : P a ((j : ℤ) + 1) * P a (((j + 1 : ℕ) : ℤ)) = P a (((1 + 1) * (j + 1) : ℕ) : ℤ) := by
      rw [P_add]; apply P_congr; push_cast; ring
    have h2 : P a (-((j : ℤ) + 1)) * P a (-(((j + 1 : ℕ) : ℤ))) = P a (-(((1 + 1) * (j + 1) : ℕ) : ℤ)) := by
      rw [P_add]; apply P_congr; push_cast; ring
    have h3 : P a ((j : ℤ) + 1) * P a (-(((j + 1 : ℕ) : ℤ))) = 1 := by
      rw [P_add, ← P_zero a]; apply P_congr; push_cast; ring
    have h4 : P a (-((j : ℤ) + 1)) * P a (((j + 1 : ℕ) : ℤ)) = 1 := by
      rw [P_add, ← P_zero a]; apply P_congr; push_cast; ring
    simp only [e, eval_X, lam, brace, pow_one]
    linear_combination -h1 + h2 + h3 - h4
  | i + 2 => by
    have ih1 := eval_e_mul_brace j (i + 1)
    have ih0 := eval_e_mul_brace j i
    set m : ℤ := ((j + 1 : ℕ) : ℤ)
    have hk : ∀ k : ℕ, P a ((j : ℤ) + 1) * P a (((k * (j + 1) : ℕ) : ℤ))
        = P a ((((k + 1) * (j + 1) : ℕ) : ℤ)) := fun k => by
      rw [P_add]; apply P_congr; push_cast; ring
    have hk' : ∀ k : ℕ, P a (-((j : ℤ) + 1)) * P a (-(((k * (j + 1) : ℕ) : ℤ)))
        = P a (-((((k + 1) * (j + 1) : ℕ) : ℤ))) := fun k => by
      rw [P_add]; apply P_congr; push_cast; ring
    have hl : ∀ k : ℕ, P a ((j : ℤ) + 1) * P a (-((((k + 1) * (j + 1) : ℕ) : ℤ)))
        = P a (-(((k * (j + 1) : ℕ) : ℤ))) := fun k => by
      rw [P_add]; apply P_congr; push_cast; ring
    have hl' : ∀ k : ℕ, P a (-((j : ℤ) + 1)) * P a ((((k + 1) * (j + 1) : ℕ) : ℤ))
        = P a (((k * (j + 1) : ℕ) : ℤ)) := fun k => by
      rw [P_add]; apply P_congr; push_cast; ring
    have hE : (e (i + 2) : R[X]).eval (lam a j)
        = lam a j * (e (i + 1) : R[X]).eval (lam a j) - (e i : R[X]).eval (lam a j) := by
      show (X * e (i + 1) - e i : R[X]).eval (lam a j) = _
      rw [eval_sub, eval_mul, eval_X]
    rw [hE, sub_mul, mul_assoc, ih1, ih0]
    simp only [lam, brace, pow_succ]
    linear_combination ((-1 : R) ^ i) * (hk (i + 2) - hk' (i + 2) - hl (i + 1) + hl' (i + 1))

theorem S_eval_lam {n i : ℕ} (h : i < n) : (S a n).eval (lam a i) = 0 := by
  rw [S, eval_prod]
  exact prod_eq_zero (mem_range.2 h) (by simp)

/-- The Hopf pairing with `S_n`, times `{1}`: `L_n(f) = {1} ⟨f, S_n⟩ = ∑_k x_{n,k} f(λ_{2k}) {2k+1}`,
from `⟨f, e_j⟩ = f(λ_j) ⟨e_j⟩` and `⟨e_j⟩ = (−1)^j [j+1]`. -/
noncomputable def L (n : ℕ) (f : R[X]) : R :=
  ∑ k ∈ range (n + 1), x a n k * brace a (2 * k + 1) * f.eval (lam a (2 * k))

theorem L_apply (n : ℕ) (f : R[X]) :
    L a n f = ∑ k ∈ range (n + 1), x a n k * brace a (2 * k + 1) * f.eval (lam a (2 * k)) := rfl

theorem L_add (n : ℕ) (f g : R[X]) : L a n (f + g) = L a n f + L a n g := by
  simp only [L, eval_add, mul_add, sum_add_distrib]

theorem L_C_mul (n : ℕ) (r : R) (f : R[X]) : L a n (C r * f) = r * L a n f := by
  simp only [L, eval_mul, eval_C, mul_sum]
  exact sum_congr rfl fun _ _ => by ring

theorem L_sum (n : ℕ) {ι : Type*} (s : Finset ι) (g : ι → R[X]) :
    L a n (∑ i ∈ s, g i) = ∑ i ∈ s, L a n (g i) := by
  simp only [L, eval_finset_sum, mul_sum]
  exact sum_comm

/-- `L_n(e_i) = (−1)^i {i+1} S_n(λ_i)`: the pairing is symmetric on the eigenbasis. -/
theorem L_e (n i : ℕ) : L a n (e i) = (-1) ^ i * brace a (i + 1) * (S a n).eval (lam a i) := by
  rw [L_apply, S_eq_U, U, eval_finset_sum, mul_sum]
  refine sum_congr rfl fun k _ => ?_
  have h1 := eval_e_mul_brace a (2 * k) i
  have h2 := eval_e_mul_brace a i (2 * k)
  rw [show (2 * k + 1) * (i + 1) = (i + 1) * (2 * k + 1) by ring, pow_mul, neg_one_sq, one_pow,
    one_mul] at h2
  rw [eval_mul, eval_C]
  linear_combination (x a n k) * h1 - ((-1) ^ i * x a n k) * h2

theorem L_X_pow_mul_e (n : ℕ) : ∀ j i : ℕ, i + j < n → L a n (X ^ j * e i) = 0
  | 0, i, h => by rw [pow_zero, one_mul, L_e, S_eval_lam a (by omega), mul_zero]
  | j + 1, 0, h => by
    rw [pow_succ, mul_assoc, show (X : R[X]) * e 0 = e 1 by simp [e]]
    exact L_X_pow_mul_e n j 1 (by omega)
  | j + 1, i + 1, h => by
    rw [pow_succ, mul_assoc, X_mul_e, mul_add, L_add, L_X_pow_mul_e n j (i + 2) (by omega),
      L_X_pow_mul_e n j i (by omega), add_zero]

/-- **Orthogonality.** `L_n` vanishes on polynomials of degree less than `n`. -/
theorem L_of_natDegree_lt {n : ℕ} (f : R[X]) (hf : f.natDegree < n) : L a n f = 0 := by
  rw [as_sum_range_C_mul_X_pow' f hf, L_sum]
  refine sum_eq_zero fun j hj => ?_
  rw [L_C_mul]
  have := L_X_pow_mul_e a n j 0 (by simp at hj; omega)
  rw [show (e 0 : R[X]) = 1 from rfl, mul_one] at this
  rw [this, mul_zero]

/-- Habiro's polynomial `R_n = ∏_{i<n} (z − λ_{2i})`. -/
noncomputable def Rh (n : ℕ) : R[X] := ∏ i ∈ range n, (X - C (lam a (2 * i)))

theorem L_Rh_of_lt {n m : ℕ} (h : n < m) : L a n (Rh a m) = 0 := by
  rw [L_apply]
  refine sum_eq_zero fun k hk => ?_
  rw [Rh, eval_prod, prod_eq_zero (mem_range.2 (show k < m by simp at hk; omega)) (by simp),
    mul_zero]

theorem L_Rh_of_gt [Nontrivial R] {n m : ℕ} (h : m < n) : L a n (Rh a m) = 0 :=
  L_of_natDegree_lt a _ (by rw [Rh, natDegree_finset_prod_X_sub_C_eq_card, card_range]; exact h)

theorem lam_sub (n i : ℕ) (h : i < n) :
    lam a (2 * n) - lam a (2 * i) = -(brace a (n + i + 1) * brace a (n - i)) := by
  have h1 : P a (((n + i + 1 : ℕ) : ℤ)) * P a (((n - i : ℕ) : ℤ)) = P a ((2 * n : ℕ) + 1) := by
    rw [P_add]; apply P_congr; push_cast [h.le]; ring
  have h2 : P a (-(((n + i + 1 : ℕ) : ℤ))) * P a (-(((n - i : ℕ) : ℤ))) = P a (-(((2 * n : ℕ) : ℤ) + 1)) := by
    rw [P_add]; apply P_congr; push_cast [h.le]; ring
  have h3 : P a (((n + i + 1 : ℕ) : ℤ)) * P a (-(((n - i : ℕ) : ℤ))) = P a ((2 * i : ℕ) + 1) := by
    rw [P_add]; apply P_congr; push_cast [h.le]; ring
  have h4 : P a (-(((n + i + 1 : ℕ) : ℤ))) * P a (((n - i : ℕ) : ℤ)) = P a (-(((2 * i : ℕ) : ℤ) + 1)) := by
    rw [P_add]; apply P_congr; push_cast [h.le]; ring
  unfold lam brace
  linear_combination h1 + h2 - h3 - h4

/-- `L_n(R_n) = (−1)^n {2n+1}!`, i.e. `⟨R_n, S_n⟩ = (−1)^n {2n+1}!/{1}`. -/
theorem L_Rh_self (n : ℕ) : L a n (Rh a n) = (-1) ^ n * braceFact a (2 * n + 1) := by
  rw [L_apply, sum_range_succ, sum_eq_zero fun k hk => ?_, zero_add]
  · have hx : x a n n = 1 := by
      rw [x, show n + 1 + n = 2 * n + 1 by ring, G_self, show n + n = 2 * n by ring, pow_mul,
        neg_one_sq, one_pow, mul_one]
    have hR : (Rh a n).eval (lam a (2 * n))
        = (-1) ^ n * ((∏ i ∈ range n, brace a (n + 1 + i)) * ∏ i ∈ range n, brace a (i + 1)) := by
      rw [Rh, eval_prod]
      simp only [eval_sub, eval_X, eval_C]
      rw [prod_congr rfl fun i hi => lam_sub a n i (mem_range.1 hi)]
      rw [prod_neg, card_range]
      congr 1
      rw [prod_mul_distrib]
      congr 1
      · exact prod_congr rfl fun i _ => by rw [show n + i + 1 = n + 1 + i by ring]
      · rw [← prod_range_reflect (fun i => brace a (i + 1)) n]
        exact prod_congr rfl fun i hi => by
          rw [show n - 1 - i + 1 = n - i by simp at hi; omega]
    rw [hx, hR, braceFact, show 2 * n + 1 = n + (n + 1) by ring, prod_range_add, prod_range_succ]
    rw [show n + n = 2 * n by ring]
    ring_nf
  · rw [Rh, eval_prod, prod_eq_zero (mem_range.2 (mem_range.1 hk)) (by simp), mul_zero]

/-- The twist eigenvalue `μ_{2k} = A^{4k²+4k} = a^{2k²+2k}`. -/
def mu2 (k : ℕ) : R := P a (2 * (k : ℤ) ^ 2 + 2 * k)

/-- `{1} ⟨t^p S_n⟩ = ∑_k x_{n,k} μ_{2k}^p {2k+1}`, from `t(e_i) = μ_i e_i` and `⟨e_{2k}⟩ = [2k+1]`. -/
def twistTrace (n p : ℕ) : R := ∑ k ∈ range (n + 1), x a n k * mu2 a k ^ p * brace a (2 * k + 1)

/-- **Masbaum 2003, Theorem 3.2** (algebraic form). Let `ω = ∑_m c_m R_m` (truncated at any
`N ≥ n`). Pairing with `S_n` picks out the `n`-th coefficient:
`{1}⟨ω, S_n⟩ = c_n · (−1)^n {2n+1}!`. So `ω` satisfies `⟨ω, S_n⟩ = ⟨t^p S_n⟩` exactly when
`c_n (−1)^n {2n+1}! = ∑_k (−1)^{n+k} [2n+1 choose n−k] μ_{2k}^p {2k+1}`, which is (33) multiplied
out. -/
theorem masbaum_coeff [Nontrivial R] (c : ℕ → R) {n N : ℕ} (hn : n ≤ N) :
    L a n (∑ m ∈ range (N + 1), C (c m) * Rh a m) = c n * ((-1) ^ n * braceFact a (2 * n + 1)) := by
  rw [L_sum, sum_eq_single n]
  · rw [L_C_mul, L_Rh_self]
  · intro m _ hmn
    rw [L_C_mul]
    rcases Nat.lt_or_gt_of_ne hmn with h | h
    · rw [L_Rh_of_gt a h, mul_zero]
    · rw [L_Rh_of_lt a h, mul_zero]
  · intro h; exact absurd (mem_range.2 (by omega)) h

theorem masbaum_theorem_3_2 [Nontrivial R] (c : ℕ → R) (p N : ℕ)
    (hω : ∀ n ≤ N, L a n (∑ m ∈ range (N + 1), C (c m) * Rh a m) = twistTrace a n p)
    {n : ℕ} (hn : n ≤ N) :
    c n * ((-1) ^ n * braceFact a (2 * n + 1))
      = ∑ k ∈ range (n + 1),
          (-1) ^ (n + k) * G a (2 * n + 1) (n + 1 + k) * mu2 a k ^ p * brace a (2 * k + 1) := by
  rw [← masbaum_coeff a c hn, hω n hn, twistTrace]
  rfl

end QOU.Masbaum
