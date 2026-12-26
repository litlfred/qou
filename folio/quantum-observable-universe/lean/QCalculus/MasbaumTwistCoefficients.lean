import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Masbaum's twist coefficients `c_{n,p}` (Masbaum 2003, Theorem 3.2)

Masbaum, *Skein-theoretical derivation of some formulas of Habiro*, Algebr. Geom. Topol. 3
(2003) 537–556, Theorem 3.2, eq. (33), p. 548. Conventions of §1 of the source: `a = A²`,
`{n} = aⁿ − a⁻ⁿ`, `[n] = {n}/{1}`, `[n]! = [1]⋯[n]`; `μᵢ = (−1)ⁱ A^{i²+2i}` (the twist
eigenvalue of `eᵢ`), `λᵢ = −a^{i+1} − a^{−i−1}`, and `Rₙ(z) = ∏_{i<n} (z − λ_{2i})`.
For `p ∈ ℤ`, Habiro's series satisfies `ω^p = Σₙ c_{n,p} Rₙ` with

    c_{n,p} = (a − a⁻¹)^{−2n} Σ_{k=0}^{n} (−1)ᵏ μ_{2k}^p [2k+1] / ([n+k+1]! [n−k]!).   (33)

## What is proved, and what stays cited

The skein theory enters only through one property, which the source recalls from
Blanchet–Habegger–Masbaum–Vogel and Habiro (§2, eqs. (3)–(4)): evaluating `ω^p` at the node
`λ_{2m}` gives `μ_{2m}^p` (the Hopf pairing with `e_{2m}` is evaluation at `λ_{2m}` times
`⟨e_{2m}⟩`, and `ω` acts on even `e_{2m}` as the twist). Granting that property, Theorem 3.2 is
pure algebra, and this file proves it:

* `masbaum_coeff_eval` — the coefficients (33) satisfy `Σ_{n≤m} c_{n,p} Rₙ(λ_{2m}) = μ_{2m}^p`
  for every `m`;
* `masbaum_coeff_unique` — they are the only coefficients that do, because `Rₙ(λ_{2m}) = 0` for
  `n > m` and `R_m(λ_{2m}) ≠ 0` (the system is triangular).

So any expansion `ω^p = Σ dₙ Rₙ` of a series with `ω^p(λ_{2m}) = μ_{2m}^p` has `dₙ = c_{n,p}`:
`masbaum_theorem_3_2`.

The proof is not the source's graphical calculus. It is Newton interpolation on the nodes
`λ_{2i}`: the Lagrange basis polynomial telescopes over the Newton basis
(`sum_newton_eq_lagrange`), which gives the divided-difference solution of the triangular
system for any nodes (`newton_eval`), and the node differences factor as
`λ_{2(j+d)} − λ_{2j} = −{d}{2j+d+1}` (`lam_sub`), which turns the divided differences into (33)
(`nodeProd_mul`). The base field is any field in which `A` is not a root of unity, e.g. `ℚ(A)`.
Nothing here uses a measured value.

-- Ref: [masbaum2003] Masbaum, Algebr. Geom. Topol. 3 (2003) 537–556, Thm 3.2, eq. (33), p. 548; §1 conventions, §2 eqs. (3)–(4)
-/

namespace QCalculus.MasbaumTwist

open Finset

variable {K : Type*} [Field K]

/-! ## §1 — Newton interpolation on arbitrary distinct nodes -/

/-- The Newton basis polynomial `Pₙ(z) = ∏_{i<n} (z − xᵢ)`. -/
def newtonP (x : ℕ → K) (n : ℕ) (z : K) : K := ∏ i ∈ range n, (z - x i)

/-- The node product `Q_{n,k} = ∏_{j ≤ n, j ≠ k} (x_k − x_j)`. -/
def nodeQ (x : ℕ → K) (n k : ℕ) : K := ∏ j ∈ (range (n + 1)).erase k, (x k - x j)

/-- The Lagrange basis polynomial for node `k` among the nodes `x₀, …, x_N`, numerator and
denominator kept apart. -/
def lagrangeNum (x : ℕ → K) (N k : ℕ) (z : K) : K := ∏ j ∈ (range (N + 1)).erase k, (z - x j)

theorem range_succ_erase_self (k : ℕ) : (range (k + 1)).erase k = range k := by
  rw [range_add_one, erase_insert (by simp)]

theorem nodeQ_ne_zero {x : ℕ → K} (hx : Function.Injective x) (n k : ℕ) : nodeQ x n k ≠ 0 := by
  refine prod_ne_zero_iff.mpr fun j hj => sub_ne_zero.mpr fun h => ?_
  exact (mem_erase.mp hj).1 (hx h).symm

theorem nodeQ_succ {x : ℕ → K} {n k : ℕ} (hk : k ≤ n) :
    nodeQ x (n + 1) k = nodeQ x n k * (x k - x (n + 1)) := by
  unfold nodeQ
  rw [range_add_one, erase_insert_of_ne (by omega), prod_insert (by simp), mul_comm]

theorem lagrangeNum_succ {x : ℕ → K} {N k : ℕ} (hk : k ≤ N) (z : K) :
    lagrangeNum x (N + 1) k z = lagrangeNum x N k z * (z - x (N + 1)) := by
  unfold lagrangeNum
  rw [range_add_one, erase_insert_of_ne (by omega), prod_insert (by simp), mul_comm]

theorem newtonP_eq {x : ℕ → K} {N k : ℕ} (hk : k ≤ N) (z : K) :
    newtonP x (N + 1) z = (z - x k) * lagrangeNum x N k z := by
  unfold newtonP lagrangeNum
  rw [← mul_prod_erase _ _ (mem_range.mpr (by omega : k < N + 1))]

/-- **The Lagrange basis polynomial telescopes over the Newton basis.** For `N ≥ k`,
`Σ_{n=k}^{N} Pₙ(z)/Q_{n,k} = ∏_{j≤N, j≠k} (z − x_j)/(x_k − x_j)`. -/
theorem sum_newton_eq_lagrange {x : ℕ → K} (hx : Function.Injective x) (k : ℕ) (z : K) :
    ∀ N, k ≤ N → ∑ n ∈ Icc k N, newtonP x n z / nodeQ x n k =
      lagrangeNum x N k z / nodeQ x N k := by
  intro N hN
  induction N, hN using Nat.le_induction with
  | base =>
    rw [Icc_self, sum_singleton]
    unfold newtonP lagrangeNum
    rw [range_succ_erase_self]
  | succ N hkN ih =>
    rw [← Finset.insert_Icc_right_eq_Icc_add_one (by omega), sum_insert (by simp), ih, nodeQ_succ hkN,
      lagrangeNum_succ hkN, newtonP_eq hkN]
    have hQ := nodeQ_ne_zero hx N k
    have hd : x k - x (N + 1) ≠ 0 := sub_ne_zero.mpr fun h => by have := hx h; omega
    simp only [div_eq_mul_inv, mul_inv]
    linear_combination (-(lagrangeNum x N k z * (nodeQ x N k)⁻¹)) * mul_inv_cancel₀ hd

/-- Evaluated at a node `x_m` with `k ≤ m`, the telescoped sum is `δ_{km}`. -/
theorem sum_newton_node {x : ℕ → K} (hx : Function.Injective x) {k m : ℕ} (hkm : k ≤ m) :
    ∑ n ∈ Icc k m, newtonP x n (x m) / nodeQ x n k = if k = m then 1 else 0 := by
  rw [sum_newton_eq_lagrange hx k (x m) m hkm]
  split_ifs with h
  · subst h
    exact div_self (nodeQ_ne_zero hx k k)
  · have : lagrangeNum x m k (x m) = 0 :=
      prod_eq_zero (mem_erase.mpr ⟨Ne.symm h, self_mem_range_succ m⟩) (sub_self _)
    rw [this, zero_div]

/-- The divided-difference coefficients `dₙ = Σ_{k≤n} f_k / Q_{n,k}`. -/
def dividedDiff (x : ℕ → K) (f : ℕ → K) (n : ℕ) : K :=
  ∑ k ∈ range (n + 1), f k / nodeQ x n k

/-- **Newton interpolation.** For distinct nodes and any values `f`,
`Σ_{n≤m} dₙ Pₙ(x_m) = f_m`. -/
theorem newton_eval {x : ℕ → K} (hx : Function.Injective x) (f : ℕ → K) (m : ℕ) :
    ∑ n ∈ range (m + 1), dividedDiff x f n * newtonP x n (x m) = f m := by
  unfold dividedDiff
  simp_rw [sum_mul]
  simp_rw [range_eq_Ico]
  rw [← sum_Ico_Ico_comm 0 (m + 1)]
  have h : ∀ i ∈ Ico 0 (m + 1), ∑ j ∈ Ico i (m + 1), f i / nodeQ x j i * newtonP x j (x m) =
      if i = m then f i else 0 := by
    intro i hi
    have him : i ≤ m := by simp at hi; omega
    rw [show Ico i (m + 1) = Icc i m from by ext j; simp only [mem_Ico, mem_Icc]; omega]
    have := sum_newton_node hx him
    calc ∑ j ∈ Icc i m, f i / nodeQ x j i * newtonP x j (x m)
        = f i * ∑ j ∈ Icc i m, newtonP x j (x m) / nodeQ x j i := by
          rw [mul_sum]; refine sum_congr rfl fun j _ => by ring
      _ = _ := by rw [this]; split_ifs <;> simp
  rw [sum_congr rfl h, sum_ite_eq' (Ico 0 (m + 1)) m f]
  simp

/-- **Triangular uniqueness.** Coefficients `d` with `Σ_{n≤m} dₙ Pₙ(x_m) = f_m` for every `m`
are the divided differences. -/
theorem newton_unique {x : ℕ → K} (hx : Function.Injective x) (f d : ℕ → K)
    (hd : ∀ m, ∑ n ∈ range (m + 1), d n * newtonP x n (x m) = f m) :
    ∀ n, d n = dividedDiff x f n := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ m ih =>
    have h1 := hd m
    have h2 := newton_eval hx f m
    rw [sum_range_succ] at h1 h2
    have hlow : ∑ n ∈ range m, d n * newtonP x n (x m) =
        ∑ n ∈ range m, dividedDiff x f n * newtonP x n (x m) :=
      sum_congr rfl fun n hn => by rw [ih n (mem_range.mp hn)]
    have hP : newtonP x m (x m) ≠ 0 :=
      prod_ne_zero_iff.mpr fun i hi => sub_ne_zero.mpr fun h => by
        have := hx h; simp at hi; omega
    have : d m * newtonP x m (x m) = dividedDiff x f m * newtonP x m (x m) := by
      rw [hlow] at h1; linear_combination h1 - h2
    exact mul_right_cancel₀ hP this

/-! ## §2 — Masbaum's conventions -/

variable (A : K)

/-- `{n} = aⁿ − a⁻ⁿ` with `a = A²`. -/
def br (n : ℕ) : K := (A ^ 2) ^ n - (A ^ 2)⁻¹ ^ n

/-- `{n}! = {1}{2}⋯{n}`. -/
def brf (n : ℕ) : K := ∏ j ∈ range n, br A (j + 1)

/-- The quantum integer `[n] = {n}/{1}`. -/
def qint (n : ℕ) : K := br A n / br A 1

/-- `[n]! = [1][2]⋯[n]`. -/
def qfact (n : ℕ) : K := ∏ j ∈ range n, qint A (j + 1)

/-- The twist eigenvalue `μᵢ = (−1)ⁱ A^{i²+2i}` (source §2, eq. (3)). -/
def mu (i : ℕ) : K := (-1) ^ i * A ^ (i ^ 2 + 2 * i)

/-- `λᵢ = −a^{i+1} − a^{−i−1}` (source §2). -/
def lam (i : ℕ) : K := -((A ^ 2) ^ (i + 1) + (A ^ 2)⁻¹ ^ (i + 1))

/-- The interpolation nodes `λ_{2i}`. -/
def node (i : ℕ) : K := lam A (2 * i)

/-- `Rₙ(z) = ∏_{i<n} (z − λ_{2i})` (source eq. (22)). -/
def R (n : ℕ) (z : K) : K := newtonP (node A) n z

/-- **Masbaum's coefficient (33).**
`c_{n,p} = (a − a⁻¹)^{−2n} Σ_{k=0}^{n} (−1)ᵏ μ_{2k}^p [2k+1] / ([n+k+1]! [n−k]!)`. -/
def coeff (n : ℕ) (p : ℤ) : K :=
  (∑ k ∈ range (n + 1),
      (-1) ^ k * mu A (2 * k) ^ p * qint A (2 * k + 1) / (qfact A (n + k + 1) * qfact A (n - k))) /
    (A ^ 2 - (A ^ 2)⁻¹) ^ (2 * n)

variable {A}

theorem br_ne_zero (hA0 : A ≠ 0) (hA : ∀ n : ℕ, 0 < n → A ^ n ≠ 1) {n : ℕ} (hn : 0 < n) :
    br A n ≠ 0 := by
  intro h
  have h' : (A ^ 2) ^ n = (A ^ 2)⁻¹ ^ n := sub_eq_zero.mp h
  have : A ^ (4 * n) = 1 := by
    have e := congrArg (· * (A ^ 2) ^ n) h'
    (try simp only at e)
    have e2 : (A ^ 2)⁻¹ ^ n * (A ^ 2) ^ n = 1 := by
      rw [← mul_pow, inv_mul_cancel₀ (pow_ne_zero 2 hA0), one_pow]
    rw [e2] at e
    rw [← e]; ring
  exact hA (4 * n) (by omega) this


/-- **The node differences factor**: `λ_{2(j+d)} − λ_{2j} = −{d}{2j+d+1}`. -/
theorem node_sub (hA0 : A ≠ 0) (j d : ℕ) :
    node A (j + d) - node A j = -(br A d * br A (2 * j + d + 1)) := by
  have ha : A ^ 2 ≠ 0 := pow_ne_zero 2 hA0
  unfold node lam br
  have ed : (A ^ 2) ^ d * (A⁻¹ ^ 2) ^ d = 1 := by
    rw [← mul_pow, ← mul_pow, mul_inv_cancel₀ hA0, one_pow, one_pow]
  simp only [← inv_pow]
  linear_combination (-((A⁻¹ ^ 2) ^ (2 * j + 1) + (A ^ 2) ^ (2 * j + 1))) * ed

theorem node_injective (hA0 : A ≠ 0) (hA : ∀ n : ℕ, 0 < n → A ^ n ≠ 1) :
    Function.Injective (node A) := by
  have key : ∀ j d, 0 < d → node A (j + d) ≠ node A j := fun j d hd h => by
    have := node_sub hA0 j d
    rw [h, sub_self] at this
    exact mul_ne_zero (br_ne_zero hA0 hA hd) (br_ne_zero hA0 hA (by omega))
      (neg_eq_zero.mp this.symm)
  intro i j h
  by_contra hij
  rcases Nat.lt_or_gt_of_ne hij with hlt | hlt
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hlt
    exact key i (d + 1) (by omega) (by rw [← add_assoc]; exact h.symm)
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hlt
    exact key j (d + 1) (by omega) (by rw [← add_assoc]; exact h)

theorem brf_succ (n : ℕ) : brf A (n + 1) = brf A n * br A (n + 1) := prod_range_succ _ _

theorem neg_one_pow_mul_self (k : ℕ) : ((-1 : K) ^ k) * (-1) ^ k = 1 := by
  rw [← pow_add, ← two_mul, pow_mul, neg_one_sq, one_pow]

/-- The diagonal node product: `∏_{j<k} (λ_{2k} − λ_{2j}) = (−1)ᵏ {2k}!`. -/
theorem nodeQ_self (hA0 : A ≠ 0) (k : ℕ) : nodeQ (node A) k k = (-1) ^ k * brf A (2 * k) := by
  unfold nodeQ
  rw [range_succ_erase_self]
  have h1 : ∀ j ∈ range k, node A k - node A j = -(br A (k - j) * br A (k + j + 1)) := by
    intro j hj
    have hjk : j ≤ k := (mem_range.mp hj).le
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hjk
    rw [node_sub hA0 j d]
    congr 3 <;> omega
  rw [prod_congr rfl h1, prod_neg, prod_mul_distrib, card_range]
  have h2 : ∏ j ∈ range k, br A (k - j) = brf A k := by
    unfold brf
    rw [← prod_range_reflect]
    refine prod_congr rfl fun j hj => ?_
    have := mem_range.mp hj
    congr 1
    omega
  have h3 : brf A (2 * k) = brf A k * ∏ j ∈ range k, br A (k + j + 1) := by
    unfold brf
    rw [two_mul, prod_range_add]
  rw [h2, h3]

/-- **The node products.** For `k ≤ n`, `Q_{n,k}·{2k+1} = (−1)ᵏ {n−k}! {n+k+1}!`. -/
theorem nodeQ_mul (hA0 : A ≠ 0) {k n : ℕ} (hkn : k ≤ n) :
    nodeQ (node A) n k * br A (2 * k + 1) = (-1) ^ k * brf A (n - k) * brf A (n + k + 1) := by
  induction n, hkn using Nat.le_induction with
  | base =>
    rw [nodeQ_self hA0, Nat.sub_self, show k + k + 1 = 2 * k + 1 by ring, brf_succ]
    simp [brf]; ring
  | succ n hkn ih =>
    rw [nodeQ_succ hkn]
    have hd : node A k - node A (n + 1) = br A (n - k + 1) * br A (n + k + 2) := by
      have := node_sub hA0 k (n - k + 1)
      rw [show k + (n - k + 1) = n + 1 by omega,
        show 2 * k + (n - k + 1) + 1 = n + k + 2 by omega] at this
      rw [← neg_sub, this, neg_neg]
    rw [hd, show n + 1 - k = n - k + 1 by omega, show n + 1 + k + 1 = n + k + 1 + 1 by ring,
      brf_succ, brf_succ]
    linear_combination (br A (n - k + 1) * br A (n + k + 2)) * ih


theorem qfact_mul (hb : br A 1 ≠ 0) (n : ℕ) : qfact A n * br A 1 ^ n = brf A n := by
  induction n with
  | zero => simp [qfact, brf]
  | succ n ih =>
    rw [qfact, prod_range_succ, ← qfact, brf_succ, ← ih, qint]
    linear_combination (qfact A n * br A (n + 1) * br A 1 ^ n) * inv_mul_cancel₀ hb

theorem brf_ne_zero (hA0 : A ≠ 0) (hA : ∀ n : ℕ, 0 < n → A ^ n ≠ 1) (n : ℕ) : brf A n ≠ 0 :=
  prod_ne_zero_iff.mpr fun j _ => br_ne_zero hA0 hA (by omega)

/-- **Formula (33) is the divided difference of `k ↦ μ_{2k}^p` on the nodes `λ_{2k}`.** -/
theorem coeff_eq_dividedDiff (hA0 : A ≠ 0) (hA : ∀ n : ℕ, 0 < n → A ^ n ≠ 1) (n : ℕ) (p : ℤ) :
    coeff A n p = dividedDiff (node A) (fun k => mu A (2 * k) ^ p) n := by
  have hb1 : br A 1 ≠ 0 := br_ne_zero hA0 hA one_pos
  have hbase : A ^ 2 - (A ^ 2)⁻¹ = br A 1 := by simp [br]
  unfold coeff dividedDiff
  rw [hbase, sum_div]
  refine sum_congr rfl fun k hk => ?_
  have hkn : k ≤ n := Nat.lt_succ_iff.mp (mem_range.mp hk)
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hkn
  have hQ := nodeQ_mul hA0 hkn
  have h2k : br A (2 * k + 1) ≠ 0 := br_ne_zero hA0 hA (by omega)
  have hQ' : nodeQ (node A) (k + d) k =
      (-1) ^ k * brf A d * brf A (2 * k + d + 1) / br A (2 * k + 1) := by
    rw [eq_div_iff h2k, hQ, show k + d - k = d by omega, show k + d + k + 1 = 2 * k + d + 1 by ring]
  have e1 := qfact_mul hb1 (k + d + k + 1)
  have e2 := qfact_mul hb1 (k + d - k)
  rw [show k + d - k = d by omega] at e2 ⊢
  rw [show k + d + k + 1 = 2 * k + d + 1 by ring] at e1 ⊢
  have hf1 : qfact A (2 * k + d + 1) = brf A (2 * k + d + 1) / br A 1 ^ (2 * k + d + 1) := by
    rw [eq_div_iff (pow_ne_zero _ hb1), e1]
  have hf2 : qfact A d = brf A d / br A 1 ^ d := by
    rw [eq_div_iff (pow_ne_zero _ hb1), e2]
  rw [hQ', hf1, hf2, qint]
  have := brf_ne_zero hA0 hA d
  have := brf_ne_zero hA0 hA (2 * k + d + 1)
  have eb : br A 1 ^ (2 * k + 2 * d + 1) * (br A 1)⁻¹ ^ (2 * k + 2 * d + 1) = 1 := by
    rw [← mul_pow, mul_inv_cancel₀ hb1, one_pow]
  simp only [div_eq_mul_inv, mul_inv, inv_inv, ← inv_pow]
  linear_combination ((-1) ^ k * mu A (2 * k) ^ p * br A (2 * k + 1)
    * (brf A (2 * k + d + 1))⁻¹ * (brf A d)⁻¹) * eb


/-! ## §3 — Theorem 3.2 -/

/-- The coefficients (33) solve the evaluation system: `Σ_{n≤m} c_{n,p} Rₙ(λ_{2m}) = μ_{2m}^p`. -/
theorem masbaum_coeff_eval (hA0 : A ≠ 0) (hA : ∀ n : ℕ, 0 < n → A ^ n ≠ 1) (p : ℤ) (m : ℕ) :
    ∑ n ∈ range (m + 1), coeff A n p * R A n (lam A (2 * m)) = mu A (2 * m) ^ p := by
  simp_rw [coeff_eq_dividedDiff hA0 hA]
  exact newton_eval (node_injective hA0 hA) (fun k => mu A (2 * k) ^ p) m

/-- Only the coefficients (33) solve it. -/
theorem masbaum_coeff_unique (hA0 : A ≠ 0) (hA : ∀ n : ℕ, 0 < n → A ^ n ≠ 1) (p : ℤ)
    (d : ℕ → K) (hd : ∀ m, ∑ n ∈ range (m + 1), d n * R A n (lam A (2 * m)) = mu A (2 * m) ^ p) :
    ∀ n, d n = coeff A n p := by
  intro n
  rw [coeff_eq_dividedDiff hA0 hA]
  exact newton_unique (node_injective hA0 hA) _ d hd n

/-- **Masbaum (2003), Theorem 3.2, eq. (33).** Let `A` be an element of a field that is nonzero
and not a root of unity (for instance the variable of `ℚ(A)`), and let `p ∈ ℤ`. If a series
`ω^p = Σₙ dₙ Rₙ` in the basis `Rₙ(z) = ∏_{i<n}(z − λ_{2i})` takes the value `μ_{2m}^p` at every
node `λ_{2m}` (that is, `Σ_{n≤m} dₙ Rₙ(λ_{2m}) = μ_{2m}^p`, since `Rₙ(λ_{2m}) = 0` for `n > m`),
then its coefficients are Masbaum's
`dₙ = c_{n,p} = (a − a⁻¹)^{−2n} Σ_{k=0}^{n} (−1)ᵏ μ_{2k}^p [2k+1] / ([n+k+1]! [n−k]!)`,
and these coefficients do take those values.

That `ω^p` has this evaluation property is the skein-theoretic input the source recalls from
Blanchet–Habegger–Masbaum–Vogel and Habiro (§2, eqs. (3)–(4)); it is the hypothesis here, not
proved. Everything else in Theorem 3.2 is proved.
Cited result: agt-v3-n1-p17-p#theorem:3.2 (part; missing:
the skein theory that gives the values at the nodes) -/
theorem masbaum_theorem_3_2 (hA0 : A ≠ 0) (hA : ∀ n : ℕ, 0 < n → A ^ n ≠ 1) (p : ℤ) :
    (∀ m, ∑ n ∈ range (m + 1), coeff A n p * R A n (lam A (2 * m)) = mu A (2 * m) ^ p) ∧
      ∀ d : ℕ → K,
        (∀ m, ∑ n ∈ range (m + 1), d n * R A n (lam A (2 * m)) = mu A (2 * m) ^ p) →
          ∀ n, d n = coeff A n p :=
  ⟨masbaum_coeff_eval hA0 hA p, masbaum_coeff_unique hA0 hA p⟩

end QCalculus.MasbaumTwist

