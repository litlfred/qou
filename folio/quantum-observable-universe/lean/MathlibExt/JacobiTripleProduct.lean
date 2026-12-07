/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Jacobi Triple Product from the Finite Rothe Identity (`qou-tpjl`)

Proves the **Jacobi triple product** over an **arbitrary commutative ring `[CommRing R]`**
(`0` `sorry`, `0` custom axioms, `0` `[Coev]`, `0` `ℝ`/`ℂ` or topological imports) directly by
stabilization of the finite bilateral Rothe (`q`-binomial) identity:

1. **Finite Homogeneous Rothe Identity & Denominator-Free Pochhammer Stabilization (`section FiniteRothe`):**
   - `rothe_homog` & `rothe_finite`:
     $$\prod_{k < M} (a + Q^k b) = \sum_{r \le M} Q^{\binom{r}{2}} \begin{bmatrix} M \\ r \end{bmatrix}_Q a^{M - r} b^r.$$
   - `qBinom_mul_qPochDiag_left` & `qBinom_mul_qPochDiag_right`: exact division-free identities
     $$\begin{bmatrix} m \\ k \end{bmatrix}_p (p; p)_k = \prod_{i < k} (1 - p^{m - k + i + 1}), \qquad
       \begin{bmatrix} m \\ k \end{bmatrix}_p (p; p)_{m - k} = \prod_{i < m - k} (1 - p^{k + i + 1}).$$
   - `qBinom_mul_qPochDiag_stabilizes`: for every $r \le 2N$ with $k = r - N$,
     $$p^{N - |k| + 1} \;\Big|\; \left(\begin{bmatrix} 2N \\ r \end{bmatrix}_p (p; p)_N - 1\right).$$

2. **Finite Bilateral Rothe Identities over `[CommRing R]` (`section BilateralRothe`):**
   - Proved universally in `(ℤ[u])[x]` (an integral domain where $u \ne 0$ cancels $u^{N(3N-2)}$)
     and pushed forward by ring homomorphism to **every** `[CommRing R]` (`0` `IsDomain` needed):
     * **Symmetric (`MTower`) form** (`bilateral_rothe_poly`, `bilateral_rothe_units`, `bilateral_rothe_laurent`):
       $$\prod_{m < N} (1 + u^{2m+1} x)(1 + u^{2m+1} x^{-1})
         = \sum_{r = 0}^{2N} u^{(r - N)^2} \begin{bmatrix} 2N \\ r \end{bmatrix}_{u^2} x^{r - N}.$$
     * **Asymmetric (Garoufalidis–Wheeler) form** (`bilateral_rothe_gw_poly`, `bilateral_rothe_gw_units`,
       `bilateral_rothe_gw_laurent`):
       $$\prod_{m < N} (1 - p^{m+1} t)(1 - p^m t^{-1})
         = \sum_{r = 0}^{2N} (-1)^{r + N} p^{\binom{r - N + 1}{2}} \begin{bmatrix} 2N \\ r \end{bmatrix}_p t^{r - N}.$$

3. **Formal Power-Series Stabilization in `(R[x, x⁻¹])[[u]]` and `(R[t, t⁻¹])[[p]]` (`section FormalJacobiTripleProduct`):**
   - `formal_jacobi_triple_product_symmetric`: in `PowerSeries (LaurentPolynomial R)` (`(R[x, x⁻¹])[[u]]`),
     $$E_\infty(x) \cdot E_\infty(x^{-1}) \cdot (u^2; u^2)_\infty = \sum_{n \in \mathbb{Z}} u^{n^2} x^n.$$
   - `formal_jacobi_triple_product_gw`: in `PowerSeries (LaurentPolynomial R)` (`(R[t, t⁻¹])[[p]]`),
     $$(p t; p)_\infty \cdot (t^{-1}; p)_\infty \cdot (p; p)_\infty = \sum_{k \in \mathbb{Z}} (-1)^k p^{k(k+1)/2} t^k.$$

TODO upstream: `Mathlib.RingTheory.PowerSeries.Basic` — formal Jacobi triple product via bilateral Rothe stabilization over `CommRing R`.

-- Ref: [andrews1976] Andrews, The Theory of Partitions (1976), Theorem 2.8 (Cauchy/Rothe proof of JTP)
-- Ref: [gasper-rahman-2004] Gasper & Rahman, Basic Hypergeometric Series (2004), §1.6, eq. (1.6.1)
-- Ref: [garoufalidis-wheeler-modular] §2.1, eq. (46)
-/

set_option autoImplicit false

namespace MathlibExt.JacobiTripleProduct

open Finset

/-! ## §1. Finite Homogeneous Rothe Identity & Pochhammer Stabilization -/

section FiniteRothe

variable {R : Type*} [CommRing R]

/-- Standard polynomial Gaussian `q`-binomial coefficient $\begin{bmatrix} n \\ k \end{bmatrix}_p \in R$
defined by Pascal recursion over any `[CommRing R]`. -/
def qBinom (p : R) : ℕ → ℕ → R
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _ + 1, 0 => 1
  | n + 1, k + 1 => qBinom p n k + p ^ (k + 1) * qBinom p n (k + 1)

/-- Boundary value $\begin{bmatrix} n \\ 0 \end{bmatrix}_p = 1$. -/
@[simp]
theorem qBinom_zero_right (p : R) (n : ℕ) : qBinom p n 0 = 1 := by
  cases n <;> rfl

/-- Vanishing of $\begin{bmatrix} n \\ k \end{bmatrix}_p$ for $n < k$. -/
theorem qBinom_of_lt (p : R) {n k : ℕ} (h : n < k) : qBinom p n k = 0 := by
  induction n generalizing k with
  | zero =>
    obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
    rfl
  | succ n ih =>
    obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
    simp only [qBinom]
    rw [ih (by omega), ih (by omega)]
    ring

/-- Diagonal boundary value $\begin{bmatrix} n \\ n \end{bmatrix}_p = 1$. -/
@[simp]
theorem qBinom_self (p : R) (n : ℕ) : qBinom p n n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [qBinom, ih, qBinom_of_lt p (Nat.lt_succ_self n), mul_zero, add_zero]

/-- `qBinom` commutes with every ring homomorphism `f : R →+* S`. -/
theorem map_qBinom {S : Type*} [CommRing S] (f : R →+* S) (p : R) (n k : ℕ) :
    f (qBinom p n k) = qBinom (f p) n k := by
  induction n generalizing k with
  | zero =>
    cases k <;> simp [qBinom]
  | succ n ih =>
    cases k with
    | zero => simp [qBinom]
    | succ k =>
      simp only [qBinom, map_add, map_mul, map_pow, ih]

/-- **Homogeneous Finite Rothe (`q`-Binomial) Theorem** over every `[CommRing R]`:
$$\prod_{k < M} (a + Q^k b) = \sum_{r \le M} Q^{\binom{r}{2}} \begin{bmatrix} M \\ r \end{bmatrix}_Q a^{M - r} b^r.$$ -/
theorem rothe_homog (Q a b : R) (M : ℕ) :
    ∏ k ∈ range M, (a + Q ^ k * b) =
      ∑ r ∈ range (M + 1), Q ^ (r.choose 2) * qBinom Q M r * a ^ (M - r) * b ^ r := by
  induction M generalizing b with
  | zero => simp [qBinom]
  | succ M ih =>
    have hp : ∏ k ∈ range (M + 1), (a + Q ^ k * b) =
        (a + b) * ∏ k ∈ range M, (a + Q ^ k * (Q * b)) := by
      rw [prod_range_succ', mul_comm]
      congr 1
      · simp
      · refine prod_congr rfl fun k _ => by ring
    rw [hp, ih (Q * b)]
    set t : ℕ → R := fun r => Q ^ (r.choose 2) * qBinom Q M r * a ^ (M - r) * (Q * b) ^ r with ht
    have hc : ∀ k : ℕ, (k + 1).choose 2 = k.choose 2 + k := fun k => by
      rw [Nat.choose_succ_succ, Nat.choose_one_right, add_comm]
    have hlast : t (M + 1) = 0 := by
      simp [ht, qBinom_of_lt Q (Nat.lt_succ_self M)]
    have ht0 : t 0 = a ^ M := by simp [ht]
    have hshift : ∑ r ∈ range (M + 1), t r = ∑ k ∈ range (M + 1), t (k + 1) + t 0 := by
      rw [← sum_range_succ' t (M + 1), sum_range_succ t (M + 1), hlast, add_zero]
    have hstep : ∀ k ∈ range (M + 1),
        Q ^ ((k + 1).choose 2) * qBinom Q (M + 1) (k + 1) * a ^ (M + 1 - (k + 1)) * b ^ (k + 1) =
          a * t (k + 1) + b * t k := by
      intro k hk
      have hkM : k ≤ M := Nat.lt_succ_iff.mp (mem_range.mp hk)
      rcases eq_or_lt_of_le hkM with rfl | hlt
      · simp only [Nat.sub_self, pow_zero, qBinom_self,
          qBinom_of_lt Q (Nat.lt_succ_self k), ht, hc k, mul_pow, pow_add]
        ring
      · have hsub : M - k = (M - (k + 1)) + 1 := by omega
        simp only [Nat.add_sub_add_right, qBinom, ht, hc k, mul_pow, pow_add]
        rw [hsub, pow_succ]
        ring
    rw [sum_range_succ' (fun r => Q ^ (r.choose 2) * qBinom Q (M + 1) r * a ^ (M + 1 - r) * b ^ r),
      sum_congr rfl hstep, sum_add_distrib, ← mul_sum, ← mul_sum, add_mul, hshift, mul_add, ht0]
    simp only [Nat.choose_zero_succ, pow_zero, qBinom_zero_right, Nat.sub_zero, one_mul, mul_one]
    rw [← pow_succ']
    ring

/-- Unital finite Rothe identity (`a = 1`):
$\prod_{k < M} (1 + Q^k z) = \sum_{r \le M} Q^{\binom{r}{2}} \begin{bmatrix} M \\ r \end{bmatrix}_Q z^r$. -/
theorem rothe_finite (Q z : R) (M : ℕ) :
    ∏ k ∈ range M, (1 + Q ^ k * z) =
      ∑ r ∈ range (M + 1), Q ^ (r.choose 2) * qBinom Q M r * z ^ r := by
  simpa using rothe_homog Q 1 z M

/-- Diagonal finite `q`-Pochhammer `(p; p)_n = ∏_{j < n} (1 - p^{j + 1})` over `[CommRing R]`. -/
def qPochDiag (p : R) (n : ℕ) : R :=
  ∏ j ∈ range n, (1 - p ^ (j + 1))

/-- Empty product `(p; p)_0 = 1`. -/
@[simp]
theorem qPochDiag_zero (p : R) : qPochDiag p 0 = 1 := rfl

/-- Step relation `(p; p)_{n+1} = (p; p)_n (1 - p^{n+1})`. -/
theorem qPochDiag_succ (p : R) (n : ℕ) :
    qPochDiag p (n + 1) = qPochDiag p n * (1 - p ^ (n + 1)) :=
  prod_range_succ _ n

/-- `qPochDiag` commutes with every ring homomorphism. -/
theorem map_qPochDiag {S : Type*} [CommRing S] (f : R →+* S) (p : R) (n : ℕ) :
    f (qPochDiag p n) = qPochDiag (f p) n := by
  simp [qPochDiag]

/-- **Left Denominator-Free Pochhammer Identity** (`0` cancellation, holds in every `[CommRing R]`):
for $k \le m$, $\begin{bmatrix} m \\ k \end{bmatrix}_p (p; p)_k = \prod_{i < k} (1 - p^{m - k + i + 1})$. -/
theorem qBinom_mul_qPochDiag_left (p : R) :
    ∀ m k : ℕ, k ≤ m →
      qBinom p m k * qPochDiag p k = ∏ i ∈ range k, (1 - p ^ (m - k + i + 1))
  | _, 0, _ => by simp
  | m + 1, k + 1, hkm => by
    rcases eq_or_lt_of_le (Nat.le_of_succ_le_succ hkm) with rfl | hlt
    · simp [qPochDiag]
    · have ih1 := qBinom_mul_qPochDiag_left p m k (Nat.le_of_lt hlt)
      have ih2 := qBinom_mul_qPochDiag_left p m (k + 1) hlt
      have hpeel : ∏ i ∈ range (k + 1), (1 - p ^ (m - (k + 1) + i + 1)) =
          (1 - p ^ (m - k)) * ∏ i ∈ range k, (1 - p ^ (m - k + i + 1)) := by
        rw [prod_range_succ', mul_comm]
        congr 1
        · rw [show m - (k + 1) + 0 + 1 = m - k by omega]
        · refine prod_congr rfl fun i _ => ?_
          rw [show m - (k + 1) + (i + 1) + 1 = m - k + i + 1 by omega]
      have hgoal : ∏ i ∈ range (k + 1), (1 - p ^ (m + 1 - (k + 1) + i + 1)) =
          (∏ i ∈ range k, (1 - p ^ (m - k + i + 1))) * (1 - p ^ (m + 1)) := by
        rw [Nat.add_sub_add_right, prod_range_succ]
        congr 1
        rw [show m - k + k + 1 = m + 1 by omega]
      rw [qBinom, add_mul, qPochDiag_succ, ← mul_assoc, ih1, mul_assoc (p ^ (k + 1)),
        ← qPochDiag_succ, ih2, hpeel, hgoal]
      have hexp : k + 1 + (m - k) = m + 1 := by omega
      calc (∏ i ∈ range k, (1 - p ^ (m - k + i + 1))) * (1 - p ^ (k + 1)) +
            p ^ (k + 1) * ((1 - p ^ (m - k)) * ∏ i ∈ range k, (1 - p ^ (m - k + i + 1)))
          = (∏ i ∈ range k, (1 - p ^ (m - k + i + 1))) *
              ((1 - p ^ (k + 1)) + (p ^ (k + 1) - p ^ (k + 1) * p ^ (m - k))) := by ring
        _ = (∏ i ∈ range k, (1 - p ^ (m - k + i + 1))) * (1 - p ^ (m + 1)) := by
            rw [← pow_add, hexp]; ring

/-- **Right Denominator-Free Pochhammer Identity** (`0` cancellation, holds in every `[CommRing R]`):
for $k \le m$, $\begin{bmatrix} m \\ k \end{bmatrix}_p (p; p)_{m - k} = \prod_{i < m - k} (1 - p^{k + i + 1})$. -/
theorem qBinom_mul_qPochDiag_right (p : R) :
    ∀ m k : ℕ, k ≤ m →
      qBinom p m k * qPochDiag p (m - k) = ∏ i ∈ range (m - k), (1 - p ^ (k + i + 1))
  | m, 0, _ => by simp [qPochDiag]
  | m + 1, k + 1, hkm => by
    rcases eq_or_lt_of_le (Nat.le_of_succ_le_succ hkm) with rfl | hlt
    · simp
    · have ih1 := qBinom_mul_qPochDiag_right p m k (Nat.le_of_lt hlt)
      have ih2 := qBinom_mul_qPochDiag_right p m (k + 1) hlt
      have hsub : m - k = (m - (k + 1)) + 1 := by omega
      have hih1' : qBinom p m k * qPochDiag p (m - k) =
          (1 - p ^ (k + 1)) * ∏ i ∈ range (m - (k + 1)), (1 - p ^ (k + 1 + i + 1)) := by
        rw [ih1, hsub, prod_range_succ', mul_comm]
        refine congrArg₂ (· * ·) ?_ ?_
        · rw [Nat.add_zero]
        · refine prod_congr rfl fun i _ => ?_
          rw [show k + (i + 1) + 1 = k + 1 + i + 1 by omega]
      have hgoal : ∏ i ∈ range (m - k), (1 - p ^ (k + 1 + i + 1)) =
          (∏ i ∈ range (m - (k + 1)), (1 - p ^ (k + 1 + i + 1))) * (1 - p ^ (m + 1)) := by
        rw [hsub, prod_range_succ]
        congr 1
        rw [show k + 1 + (m - (k + 1)) + 1 = m + 1 by omega]
      rw [Nat.add_sub_add_right, qBinom, add_mul, hih1', hgoal, hsub, qPochDiag_succ]
      calc (1 - p ^ (k + 1)) * ∏ i ∈ range (m - (k + 1)), (1 - p ^ (k + 1 + i + 1)) +
            p ^ (k + 1) * qBinom p m (k + 1) * (qPochDiag p (m - (k + 1)) * (1 - p ^ (m - (k + 1) + 1)))
          = (1 - p ^ (k + 1)) * ∏ i ∈ range (m - (k + 1)), (1 - p ^ (k + 1 + i + 1)) +
            p ^ (k + 1) * (1 - p ^ (m - k)) * (qBinom p m (k + 1) * qPochDiag p (m - (k + 1))) := by
            rw [← hsub]; ring
        _ = (∏ i ∈ range (m - (k + 1)), (1 - p ^ (k + 1 + i + 1))) *
              ((1 - p ^ (k + 1)) + (p ^ (k + 1) - p ^ (k + 1) * p ^ (m - k))) := by
            rw [ih2]; ring
        _ = (∏ i ∈ range (m - (k + 1)), (1 - p ^ (k + 1 + i + 1))) * (1 - p ^ (m + 1)) := by
            have hexp : k + 1 + (m - k) = m + 1 := by omega
            rw [← pow_add, hexp]; ring

/-- If every exponent `e i` (`i ∈ s`) is at least `M`, then `p ^ M` divides `∏_{i ∈ s} (1 - p^{e i}) - 1`. -/
theorem pow_dvd_prod_one_sub_pow_sub_one {ι : Type*} [DecidableEq ι] (p : R) (M : ℕ)
    (s : Finset ι) (e : ι → ℕ) (he : ∀ i ∈ s, M ≤ e i) :
    p ^ M ∣ (∏ i ∈ s, (1 - p ^ e i) - 1) := by
  induction s using Finset.induction with
  | empty => simp
  | @insert a s ha ih =>
    rw [prod_insert ha]
    have ih' := ih (fun i hi => he i (mem_insert_of_mem hi))
    have haM : p ^ M ∣ p ^ e a := pow_dvd_pow p (he a (mem_insert_self a s))
    have hdecomp : (1 - p ^ e a) * (∏ i ∈ s, (1 - p ^ e i)) - 1 =
        (∏ i ∈ s, (1 - p ^ e i) - 1) - p ^ e a * ∏ i ∈ s, (1 - p ^ e i) := by ring
    rw [hdecomp]
    exact dvd_sub ih' (dvd_mul_of_dvd_left haM _)

/-- Splitting `(p; p)_N = (p; p)_m * ∏_{j < N - m} (1 - p^{m + j + 1})` for `m ≤ N`. -/
theorem qPochDiag_split (p : R) {m N : ℕ} (hm : m ≤ N) :
    qPochDiag p N = qPochDiag p m * ∏ j ∈ range (N - m), (1 - p ^ (m + j + 1)) := by
  unfold qPochDiag
  conv_lhs => rw [show N = m + (N - m) by omega, prod_range_add]

/-- **Exact `p`-Adic Stabilization of Central Shifted `q`-Binomials:**
for every `N : ℕ` and `r ≤ 2 * N`, setting `d := ((r : ℤ) - N).natAbs ≤ N`,
$$p^{N - d + 1} \;\Big|\; \left(\begin{bmatrix} 2N \\ r \end{bmatrix}_p (p; p)_N - 1\right).$$ -/
theorem qBinom_mul_qPochDiag_stabilizes (p : R) (N r : ℕ) (hr : r ≤ 2 * N) :
    p ^ (N - ((r : ℤ) - N).natAbs + 1) ∣ (qBinom p (2 * N) r * qPochDiag p N - 1) := by
  by_cases hge : N ≤ r
  · have hd : ((r : ℤ) - N).natAbs = r - N := by omega
    have h2N : 2 * N - r = N - (r - N) := by omega
    have hle : 2 * N - r ≤ N := by omega
    rw [hd, qPochDiag_split p hle, ← mul_assoc, qBinom_mul_qPochDiag_right p (2 * N) r hr, h2N]
    have h1 : p ^ (N - (r - N) + 1) ∣
        (∏ i ∈ range (N - (r - N)), (1 - p ^ (r + i + 1)) - 1) :=
      pow_dvd_prod_one_sub_pow_sub_one p _ _ _ fun i _ => by omega
    have h2 : p ^ (N - (r - N) + 1) ∣
        (∏ j ∈ range (N - (N - (r - N))), (1 - p ^ (N - (r - N) + j + 1)) - 1) :=
      pow_dvd_prod_one_sub_pow_sub_one p _ _ _ fun j _ => by omega
    set P₁ := ∏ i ∈ range (N - (r - N)), (1 - p ^ (r + i + 1))
    set P₂ := ∏ j ∈ range (N - (N - (r - N))), (1 - p ^ (N - (r - N) + j + 1))
    have hid : P₁ * P₂ - 1 = (P₁ - 1) * P₂ + (P₂ - 1) := by ring
    rw [hid]
    exact dvd_add (dvd_mul_of_dvd_left h1 P₂) h2
  · push_neg at hge
    have hd : ((r : ℤ) - N).natAbs = N - r := by omega
    have hrle : r ≤ N := Nat.le_of_lt hge
    rw [hd, show N - (N - r) + 1 = r + 1 by omega, qPochDiag_split p hrle,
      ← mul_assoc, qBinom_mul_qPochDiag_left p (2 * N) r hr]
    have h1 : p ^ (r + 1) ∣ (∏ i ∈ range r, (1 - p ^ (2 * N - r + i + 1)) - 1) :=
      pow_dvd_prod_one_sub_pow_sub_one p _ _ _ fun i _ => by omega
    have h2 : p ^ (r + 1) ∣ (∏ j ∈ range (N - r), (1 - p ^ (r + j + 1)) - 1) :=
      pow_dvd_prod_one_sub_pow_sub_one p _ _ _ fun j _ => by omega
    set P₁ := ∏ i ∈ range r, (1 - p ^ (2 * N - r + i + 1))
    set P₂ := ∏ j ∈ range (N - r), (1 - p ^ (r + j + 1))
    have hid : P₁ * P₂ - 1 = (P₁ - 1) * P₂ + (P₂ - 1) := by ring
    rw [hid]
    exact dvd_add (dvd_mul_of_dvd_left h1 P₂) h2

end FiniteRothe

/-! ## §2. Finite Bilateral Rothe Identities over `[CommRing R]` -/

section BilateralRothe

private theorem sum_two_mul_range (N : ℕ) : ∑ m ∈ range N, (2 * m) = N * (N - 1) := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [sum_range_succ, ih]
    cases N with
    | zero => simp
    | succ k =>
      simp only [Nat.add_sub_cancel]
      ring

private theorem sum_succ_range (N : ℕ) : ∑ m ∈ range N, (m + 1) = (N + 1).choose 2 := by
  induction N with
  | zero => simp
  | succ N ih =>
    have hch : (N + 1 + 1).choose 2 = (N + 1).choose 1 + (N + 1).choose 2 :=
      Nat.choose_succ_succ (N + 1) 1
    rw [sum_range_succ, ih, hch, Nat.choose_one_right]
    omega

private theorem two_mul_choose_two_int (r : ℕ) :
    (2 : ℤ) * (r.choose 2 : ℤ) = (r : ℤ) * ((r : ℤ) - 1) := by
  rcases r with _ | k
  · simp
  · have hev : 2 ∣ (k + 1) * k := by
      rw [mul_comm]
      exact (Nat.even_mul_succ_self k).two_dvd
    have hnat : 2 * (k + 1).choose 2 = (k + 1) * k := by
      rw [Nat.choose_two_right, Nat.add_sub_cancel]
      exact Nat.mul_div_cancel' hev
    have hz : (2 : ℤ) * (((k + 1).choose 2 : ℕ) : ℤ) = ((k + 1 : ℕ) : ℤ) * (k : ℤ) := by
      exact_mod_cast hnat
    push_cast at hz ⊢
    linarith

private theorem bilateral_sym_exp {N r : ℕ} (hN : 1 ≤ N) (hr : r ≤ 2 * N) :
    2 * r.choose 2 + (2 * N - 1) * (2 * N - r) =
      N * (3 * N - 2) + ((r : ℤ) - N).natAbs ^ 2 := by
  suffices h : ((2 * r.choose 2 + (2 * N - 1) * (2 * N - r) : ℕ) : ℤ) =
      ((N * (3 * N - 2) + ((r : ℤ) - N).natAbs ^ 2 : ℕ) : ℤ) from
    Int.ofNat.inj h
  simp only [Nat.cast_add, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat]
  have hc := two_mul_choose_two_int r
  have hsub1 : ((2 * N - 1 : ℕ) : ℤ) = 2 * (N : ℤ) - 1 := by omega
  have hsub2 : ((2 * N - r : ℕ) : ℤ) = 2 * (N : ℤ) - r := by omega
  have hsub3 : ((3 * N - 2 : ℕ) : ℤ) = 3 * (N : ℤ) - 2 := by omega
  have habs : (((r : ℤ) - N).natAbs : ℤ) ^ 2 = ((r : ℤ) - N) ^ 2 := Int.natAbs_pow_two _
  rw [hc, hsub1, hsub2, hsub3, habs]
  ring

/-- Nonnegative triangular number `k(k+1)/2` as a `ℕ` for `k = (r : ℤ) - N`. -/
def triNat (r N : ℕ) : ℕ :=
  (((r : ℤ) - N) * ((r : ℤ) - N + 1) / 2).toNat

/-- Integer cast of `triNat r N` equals `((r : ℤ) - N) * ((r : ℤ) - N + 1) / 2`. -/
theorem triNat_cast_eq (r N : ℕ) :
    (triNat r N : ℤ) = ((r : ℤ) - N) * ((r : ℤ) - N + 1) / 2 := by
  unfold triNat
  set k : ℤ := (r : ℤ) - N
  have hnonneg : 0 ≤ k * (k + 1) / 2 := by
    apply Int.ediv_nonneg _ (by norm_num)
    rcases le_or_gt 0 k with hk | hk
    · exact mul_nonneg hk (by linarith)
    · have hk1 : k + 1 ≤ 0 := by omega
      exact mul_nonneg_of_nonpos_of_nonpos (le_of_lt hk) hk1
  exact Int.toNat_of_nonneg hnonneg

private theorem bilateral_gw_exp {N r : ℕ} (hr : r ≤ 2 * N) :
    r.choose 2 + r + N * (2 * N - r) =
      ((N + 1).choose 2 + N * N) + triNat r N := by
  set k : ℤ := (r : ℤ) - N
  have h2tri : (2 : ℤ) * (triNat r N : ℤ) = k * (k + 1) := by
    rw [triNat_cast_eq]
    have hdvd : (2 : ℤ) ∣ k * (k + 1) := by
      rcases Int.even_or_odd k with ⟨m, hm⟩ | ⟨m, hm⟩
      · rw [hm]; exact ⟨m * (m + m + 1), by ring⟩
      · rw [hm]; exact ⟨(2 * m + 1) * (m + 1), by ring⟩
    exact Int.mul_ediv_cancel' hdvd
  suffices h2 : (2 : ℤ) * ((r.choose 2 + r + N * (2 * N - r) : ℕ) : ℤ) =
      (2 : ℤ) * ((((N + 1).choose 2 + N * N) + triNat r N : ℕ) : ℤ) by
    omega
  push_cast
  have hrc := two_mul_choose_two_int r
  have hNc := two_mul_choose_two_int (N + 1)
  push_cast at hNc
  have hsub : ((2 * N - r : ℕ) : ℤ) = 2 * (N : ℤ) - r := by omega
  rw [hsub]
  dsimp only [k] at h2tri
  linear_combination hrc - hNc - h2tri

/-- Universal polynomial identity in `(ℤ[u])[x]` proving symmetric bilateral Rothe. -/
private theorem bilateral_rothe_univ_sym (N : ℕ) :
    let u₀ : Polynomial ℤ := Polynomial.X
    let x₀ : Polynomial (Polynomial ℤ) := Polynomial.X
    (∏ m ∈ range N, (x₀ + Polynomial.C (u₀ ^ (2 * m + 1)))) *
        (∏ m ∈ range N, (1 + Polynomial.C (u₀ ^ (2 * m + 1)) * x₀)) =
      ∑ r ∈ range (2 * N + 1),
        Polynomial.C (u₀ ^ (((r : ℤ) - N).natAbs ^ 2) * qBinom (u₀ ^ 2) (2 * N) r) * x₀ ^ r := by
  intro u₀ x₀
  rcases eq_or_lt_of_le (Nat.zero_le N) with rfl | hNpos
  · simp [qBinom]
  · have hN1 : 1 ≤ N := hNpos
    have hne : (Polynomial.C (u₀ ^ (N * (3 * N - 2))) : Polynomial (Polynomial ℤ)) ≠ 0 :=
      Polynomial.C_ne_zero.mpr (pow_ne_zero _ Polynomial.X_ne_zero)
    apply mul_left_cancel₀ hne
    have hsplit_exp : N * (3 * N - 2) = N * (N - 1) + N * (2 * N - 1) := by
      have : 3 * N - 2 = (N - 1) + (2 * N - 1) := by omega
      rw [this, mul_add]
    have hP1 : Polynomial.C (u₀ ^ (N * (N - 1))) *
          ∏ m ∈ range N, (x₀ + Polynomial.C (u₀ ^ (2 * m + 1))) =
        ∏ m ∈ range N, (Polynomial.C (u₀ ^ (2 * N - 1)) + Polynomial.C (u₀ ^ 2) ^ m * x₀) := by
      rw [← prod_range_reflect (fun m => x₀ + Polynomial.C (u₀ ^ (2 * m + 1))) N,
        ← sum_two_mul_range N, ← Finset.prod_pow_eq_pow_sum, map_prod, ← prod_mul_distrib]
      refine prod_congr rfl fun m hm => ?_
      have hmN : m < N := mem_range.mp hm
      have hexp : 2 * m + (2 * (N - 1 - m) + 1) = 2 * N - 1 := by omega
      rw [mul_add, ← map_mul, ← pow_add, hexp, ← map_pow, ← pow_mul, add_comm]
    have hP2 : Polynomial.C (u₀ ^ (N * (2 * N - 1))) *
          ∏ m ∈ range N, (1 + Polynomial.C (u₀ ^ (2 * m + 1)) * x₀) =
        ∏ m ∈ range N, (Polynomial.C (u₀ ^ (2 * N - 1)) + Polynomial.C (u₀ ^ 2) ^ (N + m) * x₀) := by
      have hpowC : Polynomial.C (u₀ ^ (N * (2 * N - 1))) =
          ∏ _m ∈ range N, (Polynomial.C (u₀ ^ (2 * N - 1)) : Polynomial (Polynomial ℤ)) := by
        rw [prod_const, card_range, ← map_pow, ← pow_mul, mul_comm]
      rw [hpowC, ← prod_mul_distrib]
      refine prod_congr rfl fun m _ => ?_
      have hexp : (2 * N - 1) + (2 * m + 1) = 2 * (N + m) := by omega
      rw [mul_add, mul_one, ← mul_assoc, ← map_mul, ← pow_add, hexp, pow_mul,
        map_pow Polynomial.C (u₀ ^ 2) (N + m)]
    have hLHS : Polynomial.C (u₀ ^ (N * (3 * N - 2))) *
          ((∏ m ∈ range N, (x₀ + Polynomial.C (u₀ ^ (2 * m + 1)))) *
            (∏ m ∈ range N, (1 + Polynomial.C (u₀ ^ (2 * m + 1)) * x₀))) =
        ∏ k ∈ range (2 * N), (Polynomial.C (u₀ ^ (2 * N - 1)) + Polynomial.C (u₀ ^ 2) ^ k * x₀) := by
      rw [hsplit_exp, pow_add, map_mul]
      calc (Polynomial.C (u₀ ^ (N * (N - 1))) * Polynomial.C (u₀ ^ (N * (2 * N - 1)))) *
              ((∏ m ∈ range N, (x₀ + Polynomial.C (u₀ ^ (2 * m + 1)))) *
                (∏ m ∈ range N, (1 + Polynomial.C (u₀ ^ (2 * m + 1)) * x₀)))
          = (Polynomial.C (u₀ ^ (N * (N - 1))) * ∏ m ∈ range N, (x₀ + Polynomial.C (u₀ ^ (2 * m + 1)))) *
              (Polynomial.C (u₀ ^ (N * (2 * N - 1))) * ∏ m ∈ range N, (1 + Polynomial.C (u₀ ^ (2 * m + 1)) * x₀)) := by
              ring
        _ = (∏ m ∈ range N, (Polynomial.C (u₀ ^ (2 * N - 1)) + Polynomial.C (u₀ ^ 2) ^ m * x₀)) *
              (∏ m ∈ range N, (Polynomial.C (u₀ ^ (2 * N - 1)) + Polynomial.C (u₀ ^ 2) ^ (N + m) * x₀)) := by
              rw [hP1, hP2]
        _ = ∏ k ∈ range (2 * N), (Polynomial.C (u₀ ^ (2 * N - 1)) + Polynomial.C (u₀ ^ 2) ^ k * x₀) := by
              rw [two_mul, prod_range_add]
    rw [hLHS, rothe_homog, mul_sum]
    refine sum_congr rfl fun r hr => ?_
    have hr2N : r ≤ 2 * N := Nat.lt_succ_iff.mp (mem_range.mp hr)
    rw [← map_qBinom Polynomial.C (u₀ ^ 2) (2 * N) r, ← map_pow, ← map_pow]
    have hpow_comb : (u₀ ^ 2) ^ r.choose 2 * qBinom (u₀ ^ 2) (2 * N) r *
          (u₀ ^ (2 * N - 1)) ^ (2 * N - r) =
        u₀ ^ (N * (3 * N - 2)) *
          (u₀ ^ (((r : ℤ) - N).natAbs ^ 2) * qBinom (u₀ ^ 2) (2 * N) r) := by
      rw [← pow_mul, ← pow_mul]
      calc u₀ ^ (2 * r.choose 2) * qBinom (u₀ ^ 2) (2 * N) r * u₀ ^ ((2 * N - 1) * (2 * N - r))
          = (u₀ ^ (2 * r.choose 2) * u₀ ^ ((2 * N - 1) * (2 * N - r))) *
              qBinom (u₀ ^ 2) (2 * N) r := by ring
        _ = u₀ ^ (2 * r.choose 2 + (2 * N - 1) * (2 * N - r)) * qBinom (u₀ ^ 2) (2 * N) r := by
              rw [← pow_add]
        _ = u₀ ^ (N * (3 * N - 2)) *
              (u₀ ^ (((r : ℤ) - N).natAbs ^ 2) * qBinom (u₀ ^ 2) (2 * N) r) := by
              rw [bilateral_sym_exp hN1 hr2N, pow_add, mul_assoc]
    rw [← map_mul, ← map_mul, hpow_comb, map_mul, mul_assoc]

/-- **Symmetric Finite Bilateral Rothe Identity (Polynomial Form)** over **every** `[CommRing R]`:
$$\left(\prod_{m < N} (x + u^{2m+1})\right)\left(\prod_{m < N} (1 + u^{2m+1} x)\right)
  = \sum_{r = 0}^{2N} u^{(r - N)^2} \begin{bmatrix} 2N \\ r \end{bmatrix}_{u^2} x^r.$$ -/
theorem bilateral_rothe_poly {R : Type*} [CommRing R] (u x : R) (N : ℕ) :
    (∏ m ∈ range N, (x + u ^ (2 * m + 1))) * (∏ m ∈ range N, (1 + u ^ (2 * m + 1) * x)) =
      ∑ r ∈ range (2 * N + 1), u ^ (((r : ℤ) - N).natAbs ^ 2) * qBinom (u ^ 2) (2 * N) r * x ^ r := by
  let φu : Polynomial ℤ →+* R := Polynomial.eval₂RingHom (Int.castRingHom R) u
  let φ : Polynomial (Polynomial ℤ) →+* R := Polynomial.eval₂RingHom φu x
  have h := congrArg φ (bilateral_rothe_univ_sym N)
  have hu : φu Polynomial.X = u := by simp [φu]
  have hx : φ Polynomial.X = x := by simp [φ]
  have hφC : ∀ q : Polynomial ℤ, φ (Polynomial.C q) = φu q := fun q => by simp [φ]
  simpa only [map_mul, map_prod, map_sum, map_add, map_one, map_pow, hφC, map_qBinom, hu, hx] using h

/-- **Symmetric Finite Bilateral Rothe Identity (Unit Form)** over **every** `[CommRing R]`:
for any `u : R` and unit `x : Rˣ`,
$$\prod_{m < N} (1 + u^{2m+1} x)(1 + u^{2m+1} x^{-1})
  = \sum_{r = 0}^{2N} u^{(r - N)^2} \begin{bmatrix} 2N \\ r \end{bmatrix}_{u^2} x^{r - N}.$$ -/
theorem bilateral_rothe_units {R : Type*} [CommRing R] (u : R) (x : Rˣ) (N : ℕ) :
    ∏ m ∈ range N, ((1 + u ^ (2 * m + 1) * (x : R)) * (1 + u ^ (2 * m + 1) * (↑x⁻¹ : R))) =
      ∑ r ∈ range (2 * N + 1),
        u ^ (((r : ℤ) - N).natAbs ^ 2) * qBinom (u ^ 2) (2 * N) r * ((x ^ ((r : ℤ) - N) : Rˣ) : R) := by
  have hpoly := congrArg (fun y : R => y * ((x ^ (-(N : ℤ)) : Rˣ) : R)) (bilateral_rothe_poly u (x : R) N)
  dsimp only at hpoly
  have hxinv : (x : R) * (↑x⁻¹ : R) = 1 := Units.mul_inv x
  have hL : ((∏ m ∈ range N, ((x : R) + u ^ (2 * m + 1))) *
        (∏ m ∈ range N, (1 + u ^ (2 * m + 1) * (x : R)))) * ((x ^ (-(N : ℤ)) : Rˣ) : R) =
      ∏ m ∈ range N, ((1 + u ^ (2 * m + 1) * (x : R)) * (1 + u ^ (2 * m + 1) * (↑x⁻¹ : R))) := by
    have hu_inv : x ^ (-(N : ℤ)) = (x⁻¹) ^ N := by rw [zpow_neg, zpow_natCast, inv_pow]
    have hpow : ((x ^ (-(N : ℤ)) : Rˣ) : R) = ∏ _m ∈ range N, (↑x⁻¹ : R) := by
      rw [hu_inv, Units.val_pow_eq_pow_val, prod_const, card_range]
    rw [show ((∏ m ∈ range N, ((x : R) + u ^ (2 * m + 1))) *
          (∏ m ∈ range N, (1 + u ^ (2 * m + 1) * (x : R)))) * ((x ^ (-(N : ℤ)) : Rˣ) : R) =
        (∏ m ∈ range N, (1 + u ^ (2 * m + 1) * (x : R))) *
          ((∏ m ∈ range N, ((x : R) + u ^ (2 * m + 1))) * ((x ^ (-(N : ℤ)) : Rˣ) : R)) by ring,
      hpow, ← prod_mul_distrib, ← prod_mul_distrib]
    refine prod_congr rfl fun m _ => ?_
    calc (1 + u ^ (2 * m + 1) * (x : R)) * (((x : R) + u ^ (2 * m + 1)) * (↑x⁻¹ : R))
        = (1 + u ^ (2 * m + 1) * (x : R)) * ((x : R) * (↑x⁻¹ : R) + u ^ (2 * m + 1) * (↑x⁻¹ : R)) := by ring
      _ = (1 + u ^ (2 * m + 1) * (x : R)) * (1 + u ^ (2 * m + 1) * (↑x⁻¹ : R)) := by rw [hxinv]
  rw [hL, sum_mul] at hpoly
  rw [hpoly]
  refine sum_congr rfl fun r _ => ?_
  have hxr : (x : R) ^ r * ((x ^ (-(N : ℤ)) : Rˣ) : R) = ((x ^ ((r : ℤ) - N) : Rˣ) : R) := by
    have hu : (x ^ (r : ℤ)) * (x ^ (-(N : ℤ))) = x ^ ((r : ℤ) - N) := by
      rw [sub_eq_add_neg, zpow_add]
    rw [← Units.val_pow_eq_pow_val, ← zpow_natCast, ← Units.val_mul, hu]
  rw [mul_assoc, hxr]

/-- Canonical unit `T(1) ∈ (LaurentPolynomial R)ˣ` with inverse `T(-1)`. -/
noncomputable def laurentTUnit (R : Type*) [CommRing R] : (LaurentPolynomial R)ˣ where
  val := LaurentPolynomial.T 1
  inv := LaurentPolynomial.T (-1)
  val_inv := by rw [← LaurentPolynomial.T_add]; simp
  inv_val := by rw [← LaurentPolynomial.T_add]; simp

/-- Coercion of `laurentTUnit R` is `T(1)`. -/
@[simp]
theorem laurentTUnit_val (R : Type*) [CommRing R] :
    ((laurentTUnit R : (LaurentPolynomial R)ˣ) : LaurentPolynomial R) = LaurentPolynomial.T 1 := rfl

/-- Coercion of `(laurentTUnit R)⁻¹` is `T(-1)`. -/
@[simp]
theorem laurentTUnit_inv (R : Type*) [CommRing R] :
    ((↑(laurentTUnit R)⁻¹ : (LaurentPolynomial R)ˣ) : LaurentPolynomial R) =
      LaurentPolynomial.T (-1) := rfl

private theorem laurent_T_pow (R : Type*) [CommRing R] (n : ℕ) (s : ℤ) :
    (LaurentPolynomial.T s : LaurentPolynomial R) ^ n = LaurentPolynomial.T ((n : ℤ) * s) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, ih, ← LaurentPolynomial.T_add]
    congr 1
    push_cast
    ring

/-- Integer powers of `laurentTUnit R` evaluate to `T(k)`. -/
@[simp]
theorem laurentTUnit_zpow (R : Type*) [CommRing R] (k : ℤ) :
    ((laurentTUnit R ^ k : (LaurentPolynomial R)ˣ) : LaurentPolynomial R) = LaurentPolynomial.T k := by
  cases k with
  | ofNat n =>
    rw [Int.ofNat_eq_coe, zpow_natCast, Units.val_pow_eq_pow_val, laurentTUnit_val,
      laurent_T_pow, mul_one]
  | negSucc n =>
    have heq : Int.negSucc n = -((n + 1 : ℕ) : ℤ) := by omega
    have hneg : laurentTUnit R ^ Int.negSucc n = (laurentTUnit R)⁻¹ ^ (n + 1) := by
      rw [heq, zpow_neg, zpow_natCast, inv_pow]
    rw [hneg, Units.val_pow_eq_pow_val, laurentTUnit_inv, laurent_T_pow]
    congr 1
    omega

/-- **Symmetric Finite Bilateral Rothe Identity in `LaurentPolynomial R`** over `[CommRing R]`. -/
theorem bilateral_rothe_laurent {R : Type*} [CommRing R] (u : R) (N : ℕ) :
    ∏ m ∈ range N,
        ((1 + LaurentPolynomial.C (u ^ (2 * m + 1)) * LaurentPolynomial.T 1) *
          (1 + LaurentPolynomial.C (u ^ (2 * m + 1)) * LaurentPolynomial.T (-1))) =
      ∑ r ∈ range (2 * N + 1),
        LaurentPolynomial.C (u ^ (((r : ℤ) - N).natAbs ^ 2) * qBinom (u ^ 2) (2 * N) r) *
          LaurentPolynomial.T ((r : ℤ) - N) := by
  have h := bilateral_rothe_units (LaurentPolynomial.C u) (laurentTUnit R) N
  simpa only [laurentTUnit_zpow, laurentTUnit_val, laurentTUnit_inv, map_pow, map_mul, map_qBinom] using h

/-- Universal polynomial identity in `(ℤ[p])[t]` proving asymmetric (Garoufalidis–Wheeler) bilateral Rothe. -/
private theorem bilateral_rothe_univ_gw (N : ℕ) :
    let p₀ : Polynomial ℤ := Polynomial.X
    let t₀ : Polynomial (Polynomial ℤ) := Polynomial.X
    (∏ m ∈ range N, (t₀ - Polynomial.C (p₀ ^ m))) *
        (∏ m ∈ range N, (1 - Polynomial.C (p₀ ^ (m + 1)) * t₀)) =
      ∑ r ∈ range (2 * N + 1),
        (-1) ^ (r + N) * Polynomial.C (p₀ ^ triNat r N * qBinom p₀ (2 * N) r) * t₀ ^ r := by
  intro p₀ t₀
  have hsq1 : ((-1 : Polynomial (Polynomial ℤ)) ^ N) * ((-1) ^ N) = 1 := by
    rw [← mul_pow]
    norm_num
  have hne1 : ((-1 : Polynomial (Polynomial ℤ)) ^ N) ≠ 0 := by
    intro h
    rw [h, zero_mul] at hsq1
    exact zero_ne_one hsq1
  have hnep : (Polynomial.C (p₀ ^ ((N + 1).choose 2 + N * N)) : Polynomial (Polynomial ℤ)) ≠ 0 :=
    Polynomial.C_ne_zero.mpr (pow_ne_zero _ Polynomial.X_ne_zero)
  apply mul_left_cancel₀ (mul_ne_zero hne1 hnep)
  have hP1 : (-1 : Polynomial (Polynomial ℤ)) ^ N * Polynomial.C (p₀ ^ ((N + 1).choose 2)) *
        ∏ m ∈ range N, (t₀ - Polynomial.C (p₀ ^ m)) =
      ∏ m ∈ range N, (Polynomial.C (p₀ ^ N) + Polynomial.C p₀ ^ m * (-(Polynomial.C p₀ * t₀))) := by
    rw [← prod_range_reflect (fun m => t₀ - Polynomial.C (p₀ ^ m)) N,
      ← sum_succ_range N, ← Finset.prod_pow_eq_pow_sum, map_prod]
    have hneg_prod : (-1 : Polynomial (Polynomial ℤ)) ^ N = ∏ _m ∈ range N, (-1) := by
      rw [prod_const, card_range]
    rw [hneg_prod, ← prod_mul_distrib, ← prod_mul_distrib]
    refine prod_congr rfl fun m hm => ?_
    have hmN : m < N := mem_range.mp hm
    have hexp : (m + 1) + (N - 1 - m) = N := by omega
    calc (-1 : Polynomial (Polynomial ℤ)) * Polynomial.C (p₀ ^ (m + 1)) *
            (t₀ - Polynomial.C (p₀ ^ (N - 1 - m)))
        = Polynomial.C (p₀ ^ (m + 1)) * Polynomial.C (p₀ ^ (N - 1 - m)) -
            Polynomial.C (p₀ ^ (m + 1)) * t₀ := by ring
      _ = Polynomial.C (p₀ ^ N) + Polynomial.C p₀ ^ m * (-(Polynomial.C p₀ * t₀)) := by
          rw [← map_mul, ← pow_add, hexp, show p₀ ^ (m + 1) = p₀ ^ m * p₀ from pow_succ p₀ m,
            map_mul Polynomial.C (p₀ ^ m) p₀, map_pow Polynomial.C p₀ m]
          ring
  have hP2 : Polynomial.C (p₀ ^ (N * N)) * ∏ m ∈ range N, (1 - Polynomial.C (p₀ ^ (m + 1)) * t₀) =
      ∏ m ∈ range N, (Polynomial.C (p₀ ^ N) + Polynomial.C p₀ ^ (N + m) * (-(Polynomial.C p₀ * t₀))) := by
    have hpowC : Polynomial.C (p₀ ^ (N * N)) =
        ∏ _m ∈ range N, (Polynomial.C (p₀ ^ N) : Polynomial (Polynomial ℤ)) := by
      rw [prod_const, card_range, ← map_pow, ← pow_mul]
    rw [hpowC, ← prod_mul_distrib]
    refine prod_congr rfl fun m _ => ?_
    rw [mul_sub, mul_one, ← mul_assoc, ← map_mul, ← pow_add, pow_add, pow_succ, map_mul, map_mul,
      map_pow, map_pow]
    ring
  have hLHS : ((-1 : Polynomial (Polynomial ℤ)) ^ N * Polynomial.C (p₀ ^ ((N + 1).choose 2 + N * N))) *
        ((∏ m ∈ range N, (t₀ - Polynomial.C (p₀ ^ m))) *
          (∏ m ∈ range N, (1 - Polynomial.C (p₀ ^ (m + 1)) * t₀))) =
      ∏ k ∈ range (2 * N), (Polynomial.C (p₀ ^ N) + Polynomial.C p₀ ^ k * (-(Polynomial.C p₀ * t₀))) := by
    rw [pow_add, map_mul]
    calc ((-1 : Polynomial (Polynomial ℤ)) ^ N * (Polynomial.C (p₀ ^ ((N + 1).choose 2)) * Polynomial.C (p₀ ^ (N * N)))) *
            ((∏ m ∈ range N, (t₀ - Polynomial.C (p₀ ^ m))) *
              (∏ m ∈ range N, (1 - Polynomial.C (p₀ ^ (m + 1)) * t₀)))
        = ((-1) ^ N * Polynomial.C (p₀ ^ ((N + 1).choose 2)) * ∏ m ∈ range N, (t₀ - Polynomial.C (p₀ ^ m))) *
            (Polynomial.C (p₀ ^ (N * N)) * ∏ m ∈ range N, (1 - Polynomial.C (p₀ ^ (m + 1)) * t₀)) := by ring
      _ = ∏ k ∈ range (2 * N), (Polynomial.C (p₀ ^ N) + Polynomial.C p₀ ^ k * (-(Polynomial.C p₀ * t₀))) := by
          rw [hP1, hP2, two_mul, prod_range_add]
  rw [hLHS, rothe_homog, mul_sum]
  refine sum_congr rfl fun r hr => ?_
  have hr2N : r ≤ 2 * N := Nat.lt_succ_iff.mp (mem_range.mp hr)
  rw [← map_qBinom Polynomial.C p₀ (2 * N) r, ← map_pow, ← map_pow, ← pow_mul,
    neg_eq_neg_one_mul (Polynomial.C p₀ * t₀), mul_pow, mul_pow, ← map_pow]
  have hsign : (-1 : Polynomial (Polynomial ℤ)) ^ N * (-1) ^ (r + N) = (-1) ^ r := by
    calc (-1 : Polynomial (Polynomial ℤ)) ^ N * (-1) ^ (r + N)
        = (-1) ^ r * (((-1 : Polynomial (Polynomial ℤ)) ^ N) * ((-1) ^ N)) := by rw [pow_add]; ring
      _ = (-1) ^ r := by rw [hsq1, mul_one]
  calc Polynomial.C (p₀ ^ r.choose 2) * Polynomial.C (qBinom p₀ (2 * N) r) *
          Polynomial.C (p₀ ^ (N * (2 * N - r))) * ((-1) ^ r * (Polynomial.C (p₀ ^ r) * t₀ ^ r))
      = (-1) ^ r * Polynomial.C (p₀ ^ (r.choose 2 + r + N * (2 * N - r)) * qBinom p₀ (2 * N) r) * t₀ ^ r := by
          have hexp : p₀ ^ r.choose 2 * qBinom p₀ (2 * N) r * p₀ ^ (N * (2 * N - r)) * p₀ ^ r =
              p₀ ^ (r.choose 2 + r + N * (2 * N - r)) * qBinom p₀ (2 * N) r := by
            rw [pow_add, pow_add]; ring
          calc Polynomial.C (p₀ ^ r.choose 2) * Polynomial.C (qBinom p₀ (2 * N) r) *
                  Polynomial.C (p₀ ^ (N * (2 * N - r))) * ((-1) ^ r * (Polynomial.C (p₀ ^ r) * t₀ ^ r))
              = (-1) ^ r * (Polynomial.C (p₀ ^ r.choose 2) * Polynomial.C (qBinom p₀ (2 * N) r) *
                  Polynomial.C (p₀ ^ (N * (2 * N - r))) * Polynomial.C (p₀ ^ r)) * t₀ ^ r := by ring
            _ = (-1) ^ r * Polynomial.C (p₀ ^ (r.choose 2 + r + N * (2 * N - r)) * qBinom p₀ (2 * N) r) * t₀ ^ r := by
                rw [← map_mul, ← map_mul, ← map_mul, hexp]
    _ = ((-1) ^ N * Polynomial.C (p₀ ^ ((N + 1).choose 2 + N * N))) *
          ((-1) ^ (r + N) * Polynomial.C (p₀ ^ triNat r N * qBinom p₀ (2 * N) r) * t₀ ^ r) := by
          rw [bilateral_gw_exp hr2N, pow_add, mul_assoc (p₀ ^ _), map_mul]
          calc (-1) ^ r * (Polynomial.C (p₀ ^ ((N + 1).choose 2 + N * N)) *
                  Polynomial.C (p₀ ^ triNat r N * qBinom p₀ (2 * N) r)) * t₀ ^ r
              = ((-1) ^ N * (-1) ^ (r + N)) * (Polynomial.C (p₀ ^ ((N + 1).choose 2 + N * N)) *
                  Polynomial.C (p₀ ^ triNat r N * qBinom p₀ (2 * N) r)) * t₀ ^ r := by rw [hsign]
            _ = ((-1) ^ N * Polynomial.C (p₀ ^ ((N + 1).choose 2 + N * N))) *
                  ((-1) ^ (r + N) * Polynomial.C (p₀ ^ triNat r N * qBinom p₀ (2 * N) r) * t₀ ^ r) := by ring

/-- **Asymmetric (Garoufalidis–Wheeler) Bilateral Rothe Identity (Polynomial Form)** over `[CommRing R]`. -/
theorem bilateral_rothe_gw_poly {R : Type*} [CommRing R] (p t : R) (N : ℕ) :
    (∏ m ∈ range N, (t - p ^ m)) * (∏ m ∈ range N, (1 - p ^ (m + 1) * t)) =
      ∑ r ∈ range (2 * N + 1), (-1 : R) ^ (r + N) * (p ^ triNat r N * qBinom p (2 * N) r) * t ^ r := by
  let φp : Polynomial ℤ →+* R := Polynomial.eval₂RingHom (Int.castRingHom R) p
  let φ : Polynomial (Polynomial ℤ) →+* R := Polynomial.eval₂RingHom φp t
  have h := congrArg φ (bilateral_rothe_univ_gw N)
  have hp : φp Polynomial.X = p := by simp [φp]
  have ht : φ Polynomial.X = t := by simp [φ]
  have hφC : ∀ q : Polynomial ℤ, φ (Polynomial.C q) = φp q := fun q => by simp [φ]
  simpa only [map_mul, map_prod, map_sum, map_sub, map_neg, map_one, map_pow, hφC, map_qBinom, hp, ht] using h

/-- **Asymmetric (Garoufalidis–Wheeler) Bilateral Rothe Identity (Unit Form)** over `[CommRing R]`:
$$\prod_{m < N} (1 - p^{m+1} t)(1 - p^m t^{-1})
  = \sum_{r = 0}^{2N} (-1)^{r + N} p^{\mathrm{triNat}(r, N)} \begin{bmatrix} 2N \\ r \end{bmatrix}_p t^{r - N}.$$ -/
theorem bilateral_rothe_gw_units {R : Type*} [CommRing R] (p : R) (t : Rˣ) (N : ℕ) :
    ∏ m ∈ range N, ((1 - p ^ (m + 1) * (t : R)) * (1 - p ^ m * (↑t⁻¹ : R))) =
      ∑ r ∈ range (2 * N + 1),
        (-1 : R) ^ (r + N) * (p ^ triNat r N * qBinom p (2 * N) r) * ((t ^ ((r : ℤ) - N) : Rˣ) : R) := by
  have hpoly := congrArg (fun y : R => y * ((t ^ (-(N : ℤ)) : Rˣ) : R)) (bilateral_rothe_gw_poly p (t : R) N)
  dsimp only at hpoly
  have htinv : (t : R) * (↑t⁻¹ : R) = 1 := Units.mul_inv t
  have hL : ((∏ m ∈ range N, ((t : R) - p ^ m)) *
        (∏ m ∈ range N, (1 - p ^ (m + 1) * (t : R)))) * ((t ^ (-(N : ℤ)) : Rˣ) : R) =
      ∏ m ∈ range N, ((1 - p ^ (m + 1) * (t : R)) * (1 - p ^ m * (↑t⁻¹ : R))) := by
    have ht_inv : t ^ (-(N : ℤ)) = (t⁻¹) ^ N := by rw [zpow_neg, zpow_natCast, inv_pow]
    have hpow : ((t ^ (-(N : ℤ)) : Rˣ) : R) = ∏ _m ∈ range N, (↑t⁻¹ : R) := by
      rw [ht_inv, Units.val_pow_eq_pow_val, prod_const, card_range]
    rw [show ((∏ m ∈ range N, ((t : R) - p ^ m)) *
          (∏ m ∈ range N, (1 - p ^ (m + 1) * (t : R)))) * ((t ^ (-(N : ℤ)) : Rˣ) : R) =
        (∏ m ∈ range N, (1 - p ^ (m + 1) * (t : R))) *
          ((∏ m ∈ range N, ((t : R) - p ^ m)) * ((t ^ (-(N : ℤ)) : Rˣ) : R)) by ring,
      hpow, ← prod_mul_distrib, ← prod_mul_distrib]
    refine prod_congr rfl fun m _ => ?_
    calc (1 - p ^ (m + 1) * (t : R)) * (((t : R) - p ^ m) * (↑t⁻¹ : R))
        = (1 - p ^ (m + 1) * (t : R)) * ((t : R) * (↑t⁻¹ : R) - p ^ m * (↑t⁻¹ : R)) := by ring
      _ = (1 - p ^ (m + 1) * (t : R)) * (1 - p ^ m * (↑t⁻¹ : R)) := by rw [htinv]
  rw [hL, sum_mul] at hpoly
  rw [hpoly]
  refine sum_congr rfl fun r _ => ?_
  have htr : (t : R) ^ r * ((t ^ (-(N : ℤ)) : Rˣ) : R) = ((t ^ ((r : ℤ) - N) : Rˣ) : R) := by
    have hu : (t ^ (r : ℤ)) * (t ^ (-(N : ℤ))) = t ^ ((r : ℤ) - N) := by
      rw [sub_eq_add_neg, zpow_add]
    rw [← Units.val_pow_eq_pow_val, ← zpow_natCast, ← Units.val_mul, hu]
  rw [mul_assoc, htr]

/-- **Asymmetric (Garoufalidis–Wheeler) Bilateral Rothe Identity in `LaurentPolynomial R`** over `[CommRing R]`. -/
theorem bilateral_rothe_gw_laurent {R : Type*} [CommRing R] (p : R) (N : ℕ) :
    ∏ m ∈ range N,
        ((1 - LaurentPolynomial.C (p ^ (m + 1)) * LaurentPolynomial.T 1) *
          (1 - LaurentPolynomial.C (p ^ m) * LaurentPolynomial.T (-1))) =
      ∑ r ∈ range (2 * N + 1),
        (-1 : LaurentPolynomial R) ^ (r + N) *
          LaurentPolynomial.C (p ^ triNat r N * qBinom p (2 * N) r) *
          LaurentPolynomial.T ((r : ℤ) - N) := by
  have h := bilateral_rothe_gw_units (LaurentPolynomial.C p) (laurentTUnit R) N
  simpa only [laurentTUnit_zpow, laurentTUnit_val, laurentTUnit_inv, map_pow, map_mul, map_qBinom] using h

end BilateralRothe

/-! ## §3. Formal Jacobi Triple Product in `(R[x, x⁻¹])[[u]]` and `(R[t, t⁻¹])[[p]]` -/

section FormalJacobiTripleProduct

open PowerSeries

/-- Unit `C (T 1) ∈ (PowerSeries (LaurentPolynomial R))ˣ` representing the Laurent indeterminate `x`. -/
noncomputable def psLaurentUnit (R : Type*) [CommRing R] :
    (PowerSeries (LaurentPolynomial R))ˣ where
  val := PowerSeries.C (LaurentPolynomial.T 1)
  inv := PowerSeries.C (LaurentPolynomial.T (-1))
  val_inv := by rw [← map_mul, ← LaurentPolynomial.T_add]; simp
  inv_val := by rw [← map_mul, ← LaurentPolynomial.T_add]; simp

/-- Coercion of `psLaurentUnit R` is `C(T(1))`. -/
@[simp]
theorem psLaurentUnit_val (R : Type*) [CommRing R] :
    ((psLaurentUnit R : (PowerSeries (LaurentPolynomial R))ˣ) : PowerSeries (LaurentPolynomial R)) =
      PowerSeries.C (LaurentPolynomial.T 1) := rfl

/-- Coercion of `(psLaurentUnit R)⁻¹` is `C(T(-1))`. -/
@[simp]
theorem psLaurentUnit_inv (R : Type*) [CommRing R] :
    ((↑(psLaurentUnit R)⁻¹ : (PowerSeries (LaurentPolynomial R))ˣ) : PowerSeries (LaurentPolynomial R)) =
      PowerSeries.C (LaurentPolynomial.T (-1)) := rfl

/-- Integer powers of `psLaurentUnit R` evaluate to `C(T(k))`. -/
@[simp]
theorem psLaurentUnit_zpow (R : Type*) [CommRing R] (k : ℤ) :
    (((psLaurentUnit R ^ k : (PowerSeries (LaurentPolynomial R))ˣ) :
        PowerSeries (LaurentPolynomial R))) =
      PowerSeries.C (LaurentPolynomial.T k) := by
  cases k with
  | ofNat n =>
    rw [Int.ofNat_eq_coe, zpow_natCast, Units.val_pow_eq_pow_val, psLaurentUnit_val,
      ← map_pow, laurent_T_pow, mul_one]
  | negSucc n =>
    have heq : Int.negSucc n = -((n + 1 : ℕ) : ℤ) := by omega
    have hneg : psLaurentUnit R ^ Int.negSucc n = (psLaurentUnit R)⁻¹ ^ (n + 1) := by
      rw [heq, zpow_neg, zpow_natCast, inv_pow]
    rw [hneg, Units.val_pow_eq_pow_val, psLaurentUnit_inv, ← map_pow, laurent_T_pow]
    congr 2
    omega

/-- Finite product `E_N(x) = ∏_{m < N} (1 + u^{2m+1} x) ∈ (R[x, x⁻¹])[[u]]`. -/
noncomputable def finEPos (R : Type*) [CommRing R] (N : ℕ) : PowerSeries (LaurentPolynomial R) :=
  ∏ m ∈ range N, (1 + X ^ (2 * m + 1) * C (LaurentPolynomial.T 1))

/-- Finite product `E_N(x⁻¹) = ∏_{m < N} (1 + u^{2m+1} x⁻¹) ∈ (R[x, x⁻¹])[[u]]`. -/
noncomputable def finENeg (R : Type*) [CommRing R] (N : ℕ) : PowerSeries (LaurentPolynomial R) :=
  ∏ m ∈ range N, (1 + X ^ (2 * m + 1) * C (LaurentPolynomial.T (-1)))

/-- Finite even Pochhammer `(u²; u²)_N = ∏_{j < N} (1 - u^{2(j+1)}) ∈ (R[x, x⁻¹])[[u]]`. -/
noncomputable def finPochEven (R : Type*) [CommRing R] (N : ℕ) : PowerSeries (LaurentPolynomial R) :=
  qPochDiag (X ^ 2) N

/-- Stabilized formal product `E_∞(x) = ∏_{m ≥ 0} (1 + u^{2m+1} x) ∈ (R[x, x⁻¹])[[u]]`. -/
noncomputable def formalEPos (R : Type*) [CommRing R] : PowerSeries (LaurentPolynomial R) :=
  PowerSeries.mk fun d => coeff d (finEPos R (d + 1))

/-- Stabilized formal product `E_∞(x⁻¹) = ∏_{m ≥ 0} (1 + u^{2m+1} x⁻¹) ∈ (R[x, x⁻¹])[[u]]`. -/
noncomputable def formalENeg (R : Type*) [CommRing R] : PowerSeries (LaurentPolynomial R) :=
  PowerSeries.mk fun d => coeff d (finENeg R (d + 1))

/-- Stabilized formal Pochhammer `(u²; u²)_∞ = ∏_{m ≥ 1} (1 - u^{2m}) ∈ (R[x, x⁻¹])[[u]]`. -/
noncomputable def formalPochEven (R : Type*) [CommRing R] : PowerSeries (LaurentPolynomial R) :=
  PowerSeries.mk fun d => coeff d (finPochEven R (d + 1))

/-- Symmetric formal Jacobi theta series `Θ(u; x) = ∑_{n ∈ ℤ} u^{n²} x^n ∈ (R[x, x⁻¹])[[u]]`,
indexed over the finite window `r ∈ range (2(d+1) + 1)` (`n = r - (d+1) ∈ [-(d+1), d+1]`, which
contains every integer with `n² = d`). -/
noncomputable def formalThetaSym (R : Type*) [CommRing R] : PowerSeries (LaurentPolynomial R) :=
  PowerSeries.mk fun d =>
    ∑ r ∈ range (2 * (d + 1) + 1),
      if ((r : ℤ) - (d + 1)).natAbs ^ 2 = d then LaurentPolynomial.T ((r : ℤ) - (d + 1)) else 0

/-- Constant term (`u^0` coefficient) of `formalThetaSym R` is `1 = T(0)`. -/
@[simp]
theorem coeff_zero_formalThetaSym (R : Type*) [CommRing R] :
    coeff 0 (formalThetaSym R) = 1 := by
  rw [formalThetaSym, coeff_mk]
  simp only [mul_one, sum_range_succ, sum_range_zero, zero_add]
  norm_num

private theorem coeff_mul_one_add_X_pow {S : Type*} [CommRing S] (f g : PowerSeries S)
    {d k : ℕ} (hdk : d < k) :
    coeff d (f * (1 + X ^ k * g)) = coeff d f := by
  have hzero : coeff d (X ^ k * (f * g)) = 0 := by
    rw [coeff_X_pow_mul']
    exact if_neg (by omega)
  have h1 : f * (1 + X ^ k * g) = f + X ^ k * (f * g) := by ring
  rw [h1, map_add, hzero, add_zero]

private theorem coeff_mul_one_sub_X_pow {S : Type*} [CommRing S] (f g : PowerSeries S)
    {d k : ℕ} (hdk : d < k) :
    coeff d (f * (1 - X ^ k * g)) = coeff d f := by
  have hzero : coeff d (X ^ k * (f * g)) = 0 := by
    rw [coeff_X_pow_mul']
    exact if_neg (by omega)
  have h1 : f * (1 - X ^ k * g) = f - X ^ k * (f * g) := by ring
  rw [h1, map_sub, hzero, sub_zero]

private theorem coeff_mul_one_sub_X_pow_bare {S : Type*} [CommRing S] (f : PowerSeries S)
    {d k : ℕ} (hdk : d < k) :
    coeff d (f * (1 - X ^ k)) = coeff d f := by
  have hzero : coeff d (X ^ k * f) = 0 := by
    rw [coeff_X_pow_mul']
    exact if_neg (by omega)
  have h1 : f * (1 - X ^ k) = f - X ^ k * f := by ring
  rw [h1, map_sub, hzero, sub_zero]

/-- Stabilization of degree-`d` coefficients of `finEPos R N` once `d ≤ 2 * N`. -/
theorem coeff_finEPos_stabilizes {R : Type*} [CommRing R] {d N : ℕ} (hd : d ≤ 2 * N) :
    coeff d (finEPos R N) = coeff d (formalEPos R) := by
  have step : ∀ M : ℕ, d ≤ 2 * M → coeff d (finEPos R (M + 1)) = coeff d (finEPos R M) := by
    intro M hM
    unfold finEPos
    rw [prod_range_succ]
    exact coeff_mul_one_add_X_pow _ _ (by omega)
  have hchain : ∀ M : ℕ, d ≤ 2 * M → ∀ j : ℕ, coeff d (finEPos R (M + j)) = coeff d (finEPos R M) := by
    intro M hM j
    induction j with
    | zero => rfl
    | succ j ih =>
      rw [← add_assoc, step (M + j) (by omega), ih]
  rw [formalEPos, coeff_mk]
  rcases le_or_gt N (d + 1) with hle | hgt
  · obtain ⟨j, hj⟩ : ∃ j, d + 1 = N + j := ⟨d + 1 - N, by omega⟩
    rw [hj]
    exact (hchain N hd j).symm
  · obtain ⟨j, hj⟩ : ∃ j, N = (d + 1) + j := ⟨N - (d + 1), by omega⟩
    rw [hj]
    exact hchain (d + 1) (by omega) j

/-- Stabilization of degree-`d` coefficients of `finENeg R N` once `d ≤ 2 * N`. -/
theorem coeff_finENeg_stabilizes {R : Type*} [CommRing R] {d N : ℕ} (hd : d ≤ 2 * N) :
    coeff d (finENeg R N) = coeff d (formalENeg R) := by
  have step : ∀ M : ℕ, d ≤ 2 * M → coeff d (finENeg R (M + 1)) = coeff d (finENeg R M) := by
    intro M hM
    unfold finENeg
    rw [prod_range_succ]
    exact coeff_mul_one_add_X_pow _ _ (by omega)
  have hchain : ∀ M : ℕ, d ≤ 2 * M → ∀ j : ℕ, coeff d (finENeg R (M + j)) = coeff d (finENeg R M) := by
    intro M hM j
    induction j with
    | zero => rfl
    | succ j ih =>
      rw [← add_assoc, step (M + j) (by omega), ih]
  rw [formalENeg, coeff_mk]
  rcases le_or_gt N (d + 1) with hle | hgt
  · obtain ⟨j, hj⟩ : ∃ j, d + 1 = N + j := ⟨d + 1 - N, by omega⟩
    rw [hj]
    exact (hchain N hd j).symm
  · obtain ⟨j, hj⟩ : ∃ j, N = (d + 1) + j := ⟨N - (d + 1), by omega⟩
    rw [hj]
    exact hchain (d + 1) (by omega) j

/-- Stabilization of degree-`d` coefficients of `finPochEven R N` once `d ≤ 2 * N + 1`. -/
theorem coeff_finPochEven_stabilizes {R : Type*} [CommRing R] {d N : ℕ} (hd : d ≤ 2 * N + 1) :
    coeff d (finPochEven R N) = coeff d (formalPochEven R) := by
  have step : ∀ M : ℕ, d ≤ 2 * M + 1 → coeff d (finPochEven R (M + 1)) = coeff d (finPochEven R M) := by
    intro M hM
    unfold finPochEven
    rw [qPochDiag_succ, ← pow_mul]
    exact coeff_mul_one_sub_X_pow_bare (qPochDiag (X ^ 2) M) (by omega)
  have hchain : ∀ M : ℕ, d ≤ 2 * M + 1 → ∀ j : ℕ, coeff d (finPochEven R (M + j)) = coeff d (finPochEven R M) := by
    intro M hM j
    induction j with
    | zero => rfl
    | succ j ih =>
      rw [← add_assoc, step (M + j) (by omega), ih]
  rw [formalPochEven, coeff_mk]
  rcases le_or_gt N (d + 1) with hle | hgt
  · obtain ⟨j, hj⟩ : ∃ j, d + 1 = N + j := ⟨d + 1 - N, by omega⟩
    rw [hj]
    exact (hchain N hd j).symm
  · obtain ⟨j, hj⟩ : ∃ j, N = (d + 1) + j := ⟨N - (d + 1), by omega⟩
    rw [hj]
    exact hchain (d + 1) (by omega) j

private theorem coeff_mul_congr_le {S : Type*} [CommRing S] {f₁ f₂ g₁ g₂ : PowerSeries S} {d : ℕ}
    (hf : ∀ i ≤ d, coeff i f₁ = coeff i f₂) (hg : ∀ j ≤ d, coeff j g₁ = coeff j g₂) :
    coeff d (f₁ * g₁) = coeff d (f₂ * g₂) := by
  rw [coeff_mul, coeff_mul]
  refine sum_congr rfl fun ij hij => ?_
  rw [mem_antidiagonal] at hij
  rw [hf ij.1 (by omega), hg ij.2 (by omega)]

/-- **Exact Formal Jacobi Triple Product (Symmetric `MTower` Form, `qou-tpjl`):**
Over **every** commutative ring `R`, in `PowerSeries (LaurentPolynomial R)` (`(R[x, x⁻¹])[[u]]`),
$$E_\infty(x) \cdot E_\infty(x^{-1}) \cdot (u^2; u^2)_\infty = \sum_{n \in \mathbb{Z}} u^{n^2} x^n.$$ -/
theorem formal_jacobi_triple_product_symmetric (R : Type*) [CommRing R] :
    formalEPos R * formalENeg R * formalPochEven R = formalThetaSym R := by
  ext d
  set N := d + 1
  have hstab : coeff d (formalEPos R * formalENeg R * formalPochEven R) =
      coeff d (finEPos R N * finENeg R N * finPochEven R N) := by
    symm
    refine coeff_mul_congr_le (fun i hi => ?_) (fun j hj => coeff_finPochEven_stabilizes (by omega))
    exact coeff_mul_congr_le
      (fun a ha => coeff_finEPos_stabilizes (by omega))
      (fun b hb => coeff_finENeg_stabilizes (by omega))
  rw [hstab]
  have hprod : finEPos R N * finENeg R N =
      ∏ m ∈ range N,
        ((1 + X ^ (2 * m + 1) * (psLaurentUnit R : PowerSeries (LaurentPolynomial R))) *
          (1 + X ^ (2 * m + 1) * (↑(psLaurentUnit R)⁻¹ : PowerSeries (LaurentPolynomial R)))) := by
    rw [finEPos, finENeg, ← prod_mul_distrib, psLaurentUnit_val, psLaurentUnit_inv]
  rw [hprod, bilateral_rothe_units X (psLaurentUnit R) N, finPochEven, sum_mul, map_sum]
  have hterm : ∀ r ∈ range (2 * N + 1),
      coeff d
          (X ^ (((r : ℤ) - N).natAbs ^ 2) * qBinom (X ^ 2) (2 * N) r *
            ((psLaurentUnit R ^ ((r : ℤ) - N) : (PowerSeries (LaurentPolynomial R))ˣ) :
              PowerSeries (LaurentPolynomial R)) *
            qPochDiag (X ^ 2) N) =
        if ((r : ℤ) - N).natAbs ^ 2 = d then LaurentPolynomial.T ((r : ℤ) - N) else 0 := by
    intro r hr
    have hr2N : r ≤ 2 * N := Nat.lt_succ_iff.mp (mem_range.mp hr)
    rw [psLaurentUnit_zpow]
    obtain ⟨rem, hrem⟩ := qBinom_mul_qPochDiag_stabilizes (X ^ 2 : PowerSeries (LaurentPolynomial R)) N r hr2N
    have hqb : qBinom (X ^ 2) (2 * N) r * qPochDiag (X ^ 2) N =
        1 + X ^ (2 * (N - ((r : ℤ) - N).natAbs + 1)) * rem := by
      rw [pow_mul]
      linear_combination hrem
    have hrearr : X ^ (((r : ℤ) - N).natAbs ^ 2) * qBinom (X ^ 2) (2 * N) r *
          C (LaurentPolynomial.T ((r : ℤ) - N)) * qPochDiag (X ^ 2) N =
        X ^ (((r : ℤ) - N).natAbs ^ 2) * C (LaurentPolynomial.T ((r : ℤ) - N)) +
          X ^ ((((r : ℤ) - N).natAbs ^ 2) + 2 * (N - ((r : ℤ) - N).natAbs + 1)) *
            (rem * C (LaurentPolynomial.T ((r : ℤ) - N))) := by
      calc X ^ (((r : ℤ) - N).natAbs ^ 2) * qBinom (X ^ 2) (2 * N) r *
              C (LaurentPolynomial.T ((r : ℤ) - N)) * qPochDiag (X ^ 2) N
          = X ^ (((r : ℤ) - N).natAbs ^ 2) *
              (qBinom (X ^ 2) (2 * N) r * qPochDiag (X ^ 2) N) *
              C (LaurentPolynomial.T ((r : ℤ) - N)) := by ring
        _ = X ^ (((r : ℤ) - N).natAbs ^ 2) * C (LaurentPolynomial.T ((r : ℤ) - N)) +
              (X ^ (((r : ℤ) - N).natAbs ^ 2) * X ^ (2 * (N - ((r : ℤ) - N).natAbs + 1))) *
                (rem * C (LaurentPolynomial.T ((r : ℤ) - N))) := by
            rw [hqb]; ring
        _ = X ^ (((r : ℤ) - N).natAbs ^ 2) * C (LaurentPolynomial.T ((r : ℤ) - N)) +
              X ^ ((((r : ℤ) - N).natAbs ^ 2) + 2 * (N - ((r : ℤ) - N).natAbs + 1)) *
                (rem * C (LaurentPolynomial.T ((r : ℤ) - N))) := by
            rw [← pow_add]
    rw [hrearr, map_add]
    have hdeg_gt : d < (((r : ℤ) - N).natAbs ^ 2) + 2 * (N - ((r : ℤ) - N).natAbs + 1) := by
      set m := ((r : ℤ) - N).natAbs
      have hmN : m ≤ N := by omega
      have hsq : 2 * m ≤ m ^ 2 + 1 := by nlinarith
      omega
    have hrem0 : coeff d (X ^ ((((r : ℤ) - N).natAbs ^ 2) + 2 * (N - ((r : ℤ) - N).natAbs + 1)) *
        (rem * C (LaurentPolynomial.T ((r : ℤ) - N)))) = 0 := by
      rw [coeff_X_pow_mul']
      exact if_neg (by omega)
    rw [hrem0, add_zero, coeff_X_pow_mul']
    by_cases heq : ((r : ℤ) - N).natAbs ^ 2 = d
    · rw [if_pos (by omega), heq, Nat.sub_self, coeff_zero_C, if_pos rfl]
    · by_cases hle : ((r : ℤ) - N).natAbs ^ 2 ≤ d
      · rw [if_pos hle, coeff_C, if_neg (by omega), if_neg heq]
      · rw [if_neg hle, if_neg heq]
  rw [sum_congr rfl hterm, formalThetaSym, coeff_mk]
  rfl

/-! ### Asymmetric (Garoufalidis–Wheeler) Formal Jacobi Triple Product in `(R[t, t⁻¹])[[p]]` -/

/-- Finite product `(p t; p)_N = ∏_{m < N} (1 - p^{m+1} t) ∈ (R[t, t⁻¹])[[p]]`. -/
noncomputable def finPochPosGW (R : Type*) [CommRing R] (N : ℕ) : PowerSeries (LaurentPolynomial R) :=
  ∏ m ∈ range N, (1 - X ^ (m + 1) * C (LaurentPolynomial.T 1))

/-- Finite product `(t⁻¹; p)_N = ∏_{m < N} (1 - p^m t⁻¹) ∈ (R[t, t⁻¹])[[p]]`. -/
noncomputable def finPochNegGW (R : Type*) [CommRing R] (N : ℕ) : PowerSeries (LaurentPolynomial R) :=
  ∏ m ∈ range N, (1 - X ^ m * C (LaurentPolynomial.T (-1)))

/-- Finite diagonal product `(p; p)_N = ∏_{m < N} (1 - p^{m+1}) ∈ (R[t, t⁻¹])[[p]]`. -/
noncomputable def finPochDiagGW (R : Type*) [CommRing R] (N : ℕ) : PowerSeries (LaurentPolynomial R) :=
  qPochDiag X N

/-- Stabilized `(p t; p)_∞ ∈ (R[t, t⁻¹])[[p]]`. -/
noncomputable def formalPochPosGW (R : Type*) [CommRing R] : PowerSeries (LaurentPolynomial R) :=
  PowerSeries.mk fun d => coeff d (finPochPosGW R (d + 1))

/-- Stabilized `(t⁻¹; p)_∞ ∈ (R[t, t⁻¹])[[p]]`. -/
noncomputable def formalPochNegGW (R : Type*) [CommRing R] : PowerSeries (LaurentPolynomial R) :=
  PowerSeries.mk fun d => coeff d (finPochNegGW R (d + 1))

/-- Stabilized `(p; p)_∞ ∈ (R[t, t⁻¹])[[p]]`. -/
noncomputable def formalPochDiagGW (R : Type*) [CommRing R] : PowerSeries (LaurentPolynomial R) :=
  PowerSeries.mk fun d => coeff d (finPochDiagGW R (d + 1))

/-- Nonnegative triangular exponent `(k(k+1)/2).toNat` for `k : ℤ`. -/
def intTriNat (k : ℤ) : ℕ :=
  (k * (k + 1) / 2).toNat

/-- Asymmetric formal Jacobi theta series
`Θ_GW(t; p) = ∑_{k ∈ ℤ} (-1)^k p^{k(k+1)/2} t^k ∈ (R[t, t⁻¹])[[p]]`,
indexed over the finite window `r ∈ range (2(d+1) + 1)` (`k = r - (d+1)`). -/
noncomputable def formalThetaGW (R : Type*) [CommRing R] : PowerSeries (LaurentPolynomial R) :=
  PowerSeries.mk fun d =>
    ∑ r ∈ range (2 * (d + 1) + 1),
      let k : ℤ := (r : ℤ) - (d + 1)
      if intTriNat k = d then (-1 : LaurentPolynomial R) ^ k.natAbs * LaurentPolynomial.T k else 0

/-- Stabilization of degree-`d` coefficients of `finPochPosGW R N` once `d ≤ N`. -/
theorem coeff_finPochPosGW_stabilizes {R : Type*} [CommRing R] {d N : ℕ} (hd : d ≤ N) :
    coeff d (finPochPosGW R N) = coeff d (formalPochPosGW R) := by
  have step : ∀ M : ℕ, d ≤ M → coeff d (finPochPosGW R (M + 1)) = coeff d (finPochPosGW R M) := by
    intro M hM
    unfold finPochPosGW
    rw [prod_range_succ]
    exact coeff_mul_one_sub_X_pow _ _ (by omega)
  have hchain : ∀ M : ℕ, d ≤ M → ∀ j : ℕ, coeff d (finPochPosGW R (M + j)) = coeff d (finPochPosGW R M) := by
    intro M hM j
    induction j with
    | zero => rfl
    | succ j ih =>
      rw [← add_assoc, step (M + j) (by omega), ih]
  rw [formalPochPosGW, coeff_mk]
  rcases le_or_gt N (d + 1) with hle | hgt
  · obtain ⟨j, hj⟩ : ∃ j, d + 1 = N + j := ⟨d + 1 - N, by omega⟩
    rw [hj]
    exact (hchain N hd j).symm
  · obtain ⟨j, hj⟩ : ∃ j, N = (d + 1) + j := ⟨N - (d + 1), by omega⟩
    rw [hj]
    exact hchain (d + 1) (by omega) j

/-- Stabilization of degree-`d` coefficients of `finPochNegGW R N` once `d + 1 ≤ N`. -/
theorem coeff_finPochNegGW_stabilizes {R : Type*} [CommRing R] {d N : ℕ} (hd : d + 1 ≤ N) :
    coeff d (finPochNegGW R N) = coeff d (formalPochNegGW R) := by
  have step : ∀ M : ℕ, d + 1 ≤ M → coeff d (finPochNegGW R (M + 1)) = coeff d (finPochNegGW R M) := by
    intro M hM
    unfold finPochNegGW
    rw [prod_range_succ]
    exact coeff_mul_one_sub_X_pow _ _ (by omega)
  have hchain : ∀ M : ℕ, d + 1 ≤ M → ∀ j : ℕ, coeff d (finPochNegGW R (M + j)) = coeff d (finPochNegGW R M) := by
    intro M hM j
    induction j with
    | zero => rfl
    | succ j ih =>
      rw [← add_assoc, step (M + j) (by omega), ih]
  rw [formalPochNegGW, coeff_mk]
  obtain ⟨j, hj⟩ : ∃ j, N = (d + 1) + j := ⟨N - (d + 1), by omega⟩
  rw [hj]
  exact hchain (d + 1) (by omega) j

/-- Stabilization of degree-`d` coefficients of `finPochDiagGW R N` once `d ≤ N`. -/
theorem coeff_finPochDiagGW_stabilizes {R : Type*} [CommRing R] {d N : ℕ} (hd : d ≤ N) :
    coeff d (finPochDiagGW R N) = coeff d (formalPochDiagGW R) := by
  have step : ∀ M : ℕ, d ≤ M → coeff d (finPochDiagGW R (M + 1)) = coeff d (finPochDiagGW R M) := by
    intro M hM
    unfold finPochDiagGW
    rw [qPochDiag_succ]
    exact coeff_mul_one_sub_X_pow_bare (qPochDiag X M) (by omega)
  have hchain : ∀ M : ℕ, d ≤ M → ∀ j : ℕ, coeff d (finPochDiagGW R (M + j)) = coeff d (finPochDiagGW R M) := by
    intro M hM j
    induction j with
    | zero => rfl
    | succ j ih =>
      rw [← add_assoc, step (M + j) (by omega), ih]
  rw [formalPochDiagGW, coeff_mk]
  rcases le_or_gt N (d + 1) with hle | hgt
  · obtain ⟨j, hj⟩ : ∃ j, d + 1 = N + j := ⟨d + 1 - N, by omega⟩
    rw [hj]
    exact (hchain N hd j).symm
  · obtain ⟨j, hj⟩ : ∃ j, N = (d + 1) + j := ⟨N - (d + 1), by omega⟩
    rw [hj]
    exact hchain (d + 1) (by omega) j

private theorem neg_one_pow_parity {S : Type*} [CommRing S] {a b : ℕ}
    (h : a % 2 = b % 2) : (-1 : S) ^ a = (-1 : S) ^ b := by
  have ha : a = 2 * (a / 2) + a % 2 := (Nat.div_add_mod a 2).symm
  have hb : b = 2 * (b / 2) + b % 2 := (Nat.div_add_mod b 2).symm
  rw [ha, hb, h, pow_add, pow_add, pow_mul, pow_mul]
  norm_num

/-- **Exact Formal Jacobi Triple Product (Garoufalidis–Wheeler Form in `(R[t, t⁻¹])[[p]]`, `qou-tpjl`):**
Over **every** commutative ring `R`,
$$(p t; p)_\infty \cdot (t^{-1}; p)_\infty \cdot (p; p)_\infty
  = \sum_{k \in \mathbb{Z}} (-1)^k p^{k(k+1)/2} t^k.$$ -/
theorem formal_jacobi_triple_product_gw (R : Type*) [CommRing R] :
    formalPochPosGW R * formalPochNegGW R * formalPochDiagGW R = formalThetaGW R := by
  ext d
  set N := d + 1
  have hstab : coeff d (formalPochPosGW R * formalPochNegGW R * formalPochDiagGW R) =
      coeff d (finPochPosGW R N * finPochNegGW R N * finPochDiagGW R N) := by
    symm
    refine coeff_mul_congr_le (fun i hi => ?_) (fun j hj => coeff_finPochDiagGW_stabilizes (by omega))
    exact coeff_mul_congr_le
      (fun a ha => coeff_finPochPosGW_stabilizes (by omega))
      (fun b hb => coeff_finPochNegGW_stabilizes (by omega))
  rw [hstab]
  have hprod : finPochPosGW R N * finPochNegGW R N =
      ∏ m ∈ range N,
        ((1 - X ^ (m + 1) * (psLaurentUnit R : PowerSeries (LaurentPolynomial R))) *
          (1 - X ^ m * (↑(psLaurentUnit R)⁻¹ : PowerSeries (LaurentPolynomial R)))) := by
    rw [finPochPosGW, finPochNegGW, ← prod_mul_distrib, psLaurentUnit_val, psLaurentUnit_inv]
  rw [hprod, bilateral_rothe_gw_units X (psLaurentUnit R) N, finPochDiagGW, sum_mul, map_sum]
  have hterm : ∀ r ∈ range (2 * N + 1),
      coeff d
          ((-1 : PowerSeries (LaurentPolynomial R)) ^ (r + N) *
              (X ^ triNat r N * qBinom X (2 * N) r) *
              ((psLaurentUnit R ^ ((r : ℤ) - N) : (PowerSeries (LaurentPolynomial R))ˣ) :
                PowerSeries (LaurentPolynomial R)) *
              qPochDiag X N) =
        if intTriNat ((r : ℤ) - N) = d then
          (-1 : LaurentPolynomial R) ^ ((r : ℤ) - N).natAbs * LaurentPolynomial.T ((r : ℤ) - N)
        else 0 := by
    intro r hr
    have hr2N : r ≤ 2 * N := Nat.lt_succ_iff.mp (mem_range.mp hr)
    rw [psLaurentUnit_zpow]
    obtain ⟨rem, hrem⟩ := qBinom_mul_qPochDiag_stabilizes (X : PowerSeries (LaurentPolynomial R)) N r hr2N
    have hqb : qBinom (X : PowerSeries (LaurentPolynomial R)) (2 * N) r * qPochDiag X N =
        1 + X ^ (N - ((r : ℤ) - N).natAbs + 1) * rem := by
      linear_combination hrem
    have hsign : (-1 : PowerSeries (LaurentPolynomial R)) ^ (r + N) *
          C (LaurentPolynomial.T ((r : ℤ) - N)) =
        C ((-1 : LaurentPolynomial R) ^ ((r : ℤ) - N).natAbs * LaurentPolynomial.T ((r : ℤ) - N)) := by
      have hpar : (r + N) % 2 = ((r : ℤ) - N).natAbs % 2 := by omega
      rw [neg_one_pow_parity hpar, map_mul, map_pow, map_neg, map_one]
    set c_r : LaurentPolynomial R :=
      (-1 : LaurentPolynomial R) ^ ((r : ℤ) - N).natAbs * LaurentPolynomial.T ((r : ℤ) - N)
    have hrearr : (-1 : PowerSeries (LaurentPolynomial R)) ^ (r + N) *
          (X ^ triNat r N * qBinom X (2 * N) r) * C (LaurentPolynomial.T ((r : ℤ) - N)) * qPochDiag X N =
        X ^ triNat r N * C c_r +
          X ^ (triNat r N + (N - ((r : ℤ) - N).natAbs + 1)) * (rem * C c_r) := by
      calc (-1 : PowerSeries (LaurentPolynomial R)) ^ (r + N) *
              (X ^ triNat r N * qBinom X (2 * N) r) * C (LaurentPolynomial.T ((r : ℤ) - N)) * qPochDiag X N
          = X ^ triNat r N * (qBinom X (2 * N) r * qPochDiag X N) *
              ((-1) ^ (r + N) * C (LaurentPolynomial.T ((r : ℤ) - N))) := by ring
        _ = X ^ triNat r N * C c_r +
              (X ^ triNat r N * X ^ (N - ((r : ℤ) - N).natAbs + 1)) * (rem * C c_r) := by
            rw [hqb, hsign]; ring
        _ = X ^ triNat r N * C c_r +
              X ^ (triNat r N + (N - ((r : ℤ) - N).natAbs + 1)) * (rem * C c_r) := by
            rw [← pow_add]
    rw [hrearr, map_add]
    have hdeg_gt : d < triNat r N + (N - ((r : ℤ) - N).natAbs + 1) := by
      set k : ℤ := (r : ℤ) - N
      have hkN : k.natAbs ≤ N := by omega
      have h2tri : (triNat r N : ℤ) = k * (k + 1) / 2 := triNat_cast_eq r N
      have hbound : (k.natAbs : ℤ) ≤ (triNat r N : ℤ) + 1 := by
        rcases le_or_gt 0 k with hk0 | hk0
        · have habs : (k.natAbs : ℤ) = k := Int.natAbs_of_nonneg hk0
          have hsq : 0 ≤ (k - 1) ^ 2 := sq_nonneg (k - 1)
          have hmul : 2 * k ≤ k * (k + 1) + 2 := by linarith
          omega
        · have habs : (k.natAbs : ℤ) = -k := Int.ofNat_natAbs_of_nonpos (le_of_lt hk0)
          have hprod_nn : 0 ≤ (k + 1) * (k + 2) := by
            rcases le_or_gt (-1) k with h1 | h1
            · have hk1 : k = -1 := by omega
              rw [hk1]
              norm_num
            · exact mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
          have hmul : 2 * (-k) ≤ k * (k + 1) + 2 := by linarith
          omega
      omega
    have hrem0 : coeff d (X ^ (triNat r N + (N - ((r : ℤ) - N).natAbs + 1)) * (rem * C c_r)) = 0 := by
      rw [coeff_X_pow_mul']
      exact if_neg (by omega)
    have htri_eq : triNat r N = intTriNat ((r : ℤ) - N) := rfl
    rw [hrem0, add_zero, htri_eq, coeff_X_pow_mul']
    by_cases heq : intTriNat ((r : ℤ) - N) = d
    · rw [if_pos (by omega), heq, Nat.sub_self, coeff_zero_C, if_pos rfl]
    · by_cases hle : intTriNat ((r : ℤ) - N) ≤ d
      · rw [if_pos hle, coeff_C, if_neg (by omega), if_neg heq]
      · rw [if_neg hle, if_neg heq]
  rw [sum_congr rfl hterm, formalThetaGW, coeff_mk]
  rfl

end FormalJacobiTripleProduct

end MathlibExt.JacobiTripleProduct
