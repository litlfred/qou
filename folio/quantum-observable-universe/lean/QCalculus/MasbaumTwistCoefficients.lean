import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.NormNum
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
(`nodeProd_mul`). The base ring is any commutative ring in which `A` and all `{n}`, `n ≥ 1`, are units, for
instance a field in which `A` is not a root of unity, such as `ℚ(A)`.
Nothing here uses a measured value.

-- Ref: [masbaum2003] Masbaum, Algebr. Geom. Topol. 3 (2003) 537–556, Thm 3.2, eq. (33), p. 548; §1 conventions, §2 eqs. (3)–(4)
-/

namespace QCalculus.MasbaumTwist

open Finset

variable {K : Type*} [CommRing K]

/-! ## §1 — Newton interpolation on nodes with invertible differences -/

/-- The Newton basis polynomial `Pₙ(z) = ∏_{i<n} (z − xᵢ)`. -/
def newtonP (x : ℕ → K) (n : ℕ) (z : K) : K := ∏ i ∈ range n, (z - x i)

/-- The node product `Q_{n,k} = ∏_{j ≤ n, j ≠ k} (x_k − x_j)`. -/
def nodeQ (x : ℕ → K) (n k : ℕ) : K := ∏ j ∈ (range (n + 1)).erase k, (x k - x j)

/-- The Lagrange basis polynomial for node `k` among the nodes `x₀, …, x_N`, numerator and
denominator kept apart. -/
def lagrangeNum (x : ℕ → K) (N k : ℕ) (z : K) : K := ∏ j ∈ (range (N + 1)).erase k, (z - x j)

theorem range_succ_erase_self (k : ℕ) : (range (k + 1)).erase k = range k := by
  rw [range_add_one, erase_insert (by simp)]

theorem isUnit_nodeQ {x : ℕ → K} (hx : Pairwise fun i j => IsUnit (x i - x j)) (n k : ℕ) :
    IsUnit (nodeQ x n k) :=
  IsUnit.prod_iff.2 fun _ hj => hx (mem_erase.mp hj).1.symm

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
theorem sum_newton_eq_lagrange {x : ℕ → K} (hx : Pairwise fun i j => IsUnit (x i - x j)) (k : ℕ) (z : K) :
    ∀ N, k ≤ N → ∑ n ∈ Icc k N, newtonP x n z * Ring.inverse (nodeQ x n k) =
      lagrangeNum x N k z * Ring.inverse (nodeQ x N k) := by
  intro N hN
  induction N, hN using Nat.le_induction with
  | base =>
    rw [Icc_self, sum_singleton]
    unfold newtonP lagrangeNum
    rw [range_succ_erase_self]
  | succ N hkN ih =>
    rw [← Finset.insert_Icc_right_eq_Icc_add_one (by omega), sum_insert (by simp), ih, nodeQ_succ hkN,
      lagrangeNum_succ hkN, newtonP_eq hkN]
    have hd : IsUnit (x k - x (N + 1)) := hx (by omega)
    rw [Ring.mul_inverse_rev]
    linear_combination (-(lagrangeNum x N k z * Ring.inverse (nodeQ x N k))) *
      Ring.mul_inverse_cancel _ hd

/-- Evaluated at a node `x_m` with `k ≤ m`, the telescoped sum is `δ_{km}`. -/
theorem sum_newton_node {x : ℕ → K} (hx : Pairwise fun i j => IsUnit (x i - x j)) {k m : ℕ} (hkm : k ≤ m) :
    ∑ n ∈ Icc k m, newtonP x n (x m) * Ring.inverse (nodeQ x n k) = if k = m then 1 else 0 := by
  rw [sum_newton_eq_lagrange hx k (x m) m hkm]
  split_ifs with h
  · subst h
    exact Ring.mul_inverse_cancel _ (isUnit_nodeQ hx k k)
  · have : lagrangeNum x m k (x m) = 0 :=
      prod_eq_zero (mem_erase.mpr ⟨Ne.symm h, self_mem_range_succ m⟩) (sub_self _)
    rw [this, zero_mul]

/-- The divided-difference coefficients `dₙ = Σ_{k≤n} f_k / Q_{n,k}`. -/
noncomputable def dividedDiff (x : ℕ → K) (f : ℕ → K) (n : ℕ) : K :=
  ∑ k ∈ range (n + 1), f k * Ring.inverse (nodeQ x n k)

/-- **Newton interpolation.** If the differences of the nodes are units, then for any values `f`,
`Σ_{n≤m} dₙ Pₙ(x_m) = f_m`. -/
theorem newton_eval {x : ℕ → K} (hx : Pairwise fun i j => IsUnit (x i - x j)) (f : ℕ → K) (m : ℕ) :
    ∑ n ∈ range (m + 1), dividedDiff x f n * newtonP x n (x m) = f m := by
  unfold dividedDiff
  simp_rw [sum_mul]
  rw [range_eq_Ico, ← sum_Ico_Ico_comm 0 (m + 1)]
  have h : ∀ i ∈ Ico 0 (m + 1), ∑ j ∈ Ico i (m + 1), f i * Ring.inverse (nodeQ x j i) * newtonP x j (x m) =
      if i = m then f i else 0 := by
    intro i hi
    have him : i ≤ m := by simp at hi; omega
    rw [show Ico i (m + 1) = Icc i m from by ext j; simp only [mem_Ico, mem_Icc]; omega]
    have := sum_newton_node hx him
    calc ∑ j ∈ Icc i m, f i * Ring.inverse (nodeQ x j i) * newtonP x j (x m)
        = f i * ∑ j ∈ Icc i m, newtonP x j (x m) * Ring.inverse (nodeQ x j i) := by
          rw [mul_sum]; refine sum_congr rfl fun j _ => by ring
      _ = _ := by rw [this]; split_ifs <;> simp
  rw [sum_congr rfl h, sum_ite_eq' (Ico 0 (m + 1)) m f]
  simp

/-- **Triangular uniqueness.** Coefficients `d` with `Σ_{n≤m} dₙ Pₙ(x_m) = f_m` for every `m`
are the divided differences. -/
theorem newton_unique {x : ℕ → K} (hx : Pairwise fun i j => IsUnit (x i - x j)) (f d : ℕ → K)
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
    have hP : IsUnit (newtonP x m (x m)) :=
      IsUnit.prod_iff.2 fun i hi => hx (by simp at hi; omega)
    have : d m * newtonP x m (x m) = dividedDiff x f m * newtonP x m (x m) := by
      rw [hlow] at h1; linear_combination h1 - h2
    exact hP.mul_right_cancel this

/-! ## §2 — Masbaum's conventions -/

variable (A : Kˣ)

/-- `{n} = aⁿ − a⁻ⁿ` with `a = A²`. -/
def br (n : ℕ) : K := ((A : K) ^ 2) ^ n - ((↑A⁻¹ : K) ^ 2) ^ n

/-- `{n}! = {1}{2}⋯{n}`. -/
def brf (n : ℕ) : K := ∏ j ∈ range n, br A (j + 1)

/-- The quantum integer `[n] = {n}/{1}`. -/
noncomputable def qint (n : ℕ) : K := br A n * Ring.inverse (br A 1)

/-- `[n]! = [1][2]⋯[n]`. -/
noncomputable def qfact (n : ℕ) : K := ∏ j ∈ range n, qint A (j + 1)

/-- The twist eigenvalue `μᵢ = (−1)ⁱ A^{i²+2i}` (source §2, eq. (3)). -/
def mu (i : ℕ) : Kˣ := (-1) ^ i * A ^ (i ^ 2 + 2 * i)

/-- `λᵢ = −a^{i+1} − a^{−i−1}` (source §2). -/
def lam (i : ℕ) : K := -(((A : K) ^ 2) ^ (i + 1) + ((↑A⁻¹ : K) ^ 2) ^ (i + 1))

/-- The interpolation nodes `λ_{2i}`. -/
def node (i : ℕ) : K := lam A (2 * i)

/-- `Rₙ(z) = ∏_{i<n} (z − λ_{2i})` (source eq. (22)). -/
def R (n : ℕ) (z : K) : K := newtonP (node A) n z

/-- **Masbaum's coefficient (33).**
`c_{n,p} = (a − a⁻¹)^{−2n} Σ_{k=0}^{n} (−1)ᵏ μ_{2k}^p [2k+1] / ([n+k+1]! [n−k]!)`. -/
noncomputable def coeff (n : ℕ) (p : ℤ) : K :=
  (∑ k ∈ range (n + 1),
      (-1) ^ k * ((mu A (2 * k) ^ p : Kˣ) : K) * qint A (2 * k + 1) *
        Ring.inverse (qfact A (n + k + 1) * qfact A (n - k))) *
    Ring.inverse ((A : K) ^ 2 - (↑A⁻¹ : K) ^ 2) ^ (2 * n)

variable {A}

/-- Over a field the hypothesis of this section says that `A` is not a root of unity. -/
theorem isUnit_br_of_forall_pow_ne_one {F : Type*} [CommRing F] (hF : ∀ x : F, x ≠ 0 → IsUnit x)
    (A : Fˣ) (hA : ∀ n : ℕ, 0 < n → A ^ n ≠ 1) (n : ℕ) (hn : 0 < n) : IsUnit (br A n) := by
  refine hF _ fun h => hA (4 * n) (by omega) (Units.ext ?_)
  have e : ((A : F) ^ 2) ^ n * ((↑A⁻¹ : F) ^ 2) ^ n = 1 := by
    rw [← mul_pow, ← mul_pow, Units.mul_inv, one_pow, one_pow]
  have h' : ((A : F) ^ 2) ^ n = ((↑A⁻¹ : F) ^ 2) ^ n := sub_eq_zero.mp h
  rw [Units.val_pow_eq_pow_val, Units.val_one, show 4 * n = 2 * n + 2 * n by ring, pow_add, pow_mul]
  nth_rewrite 2 [h']
  exact e

/-- **The node differences factor**: `λ_{2(j+d)} − λ_{2j} = −{d}{2j+d+1}`. -/
theorem node_sub (A : Kˣ) (j d : ℕ) :
    node A (j + d) - node A j = -(br A d * br A (2 * j + d + 1)) := by
  unfold node lam br
  have ed : ((A : K) ^ 2) ^ d * ((↑A⁻¹ : K) ^ 2) ^ d = 1 := by
    rw [← mul_pow, ← mul_pow, Units.mul_inv, one_pow, one_pow]
  linear_combination (-(((↑A⁻¹ : K) ^ 2) ^ (2 * j + 1) + ((A : K) ^ 2) ^ (2 * j + 1))) * ed

theorem node_sub_isUnit (hA : ∀ n : ℕ, 0 < n → IsUnit (br A n)) :
    Pairwise fun i j => IsUnit (node A i - node A j) := by
  have key : ∀ j d, 0 < d → IsUnit (node A (j + d) - node A j) := fun j d hd => by
    rw [node_sub A j d]
    exact ((hA d hd).mul (hA _ (by omega))).neg
  intro i j hij
  rcases Nat.lt_or_gt_of_ne hij with hlt | hlt
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hlt
    rw [← neg_sub]
    exact (key i (d + 1) (by omega)).neg
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hlt
    exact key j (d + 1) (by omega)

theorem brf_succ (n : ℕ) : brf A (n + 1) = brf A n * br A (n + 1) := prod_range_succ _ _

theorem neg_one_pow_mul_self (k : ℕ) : ((-1 : K) ^ k) * (-1) ^ k = 1 := by
  rw [← pow_add, ← two_mul, pow_mul, neg_one_sq, one_pow]

/-- The diagonal node product: `∏_{j<k} (λ_{2k} − λ_{2j}) = (−1)ᵏ {2k}!`. -/
theorem nodeQ_self (A : Kˣ) (k : ℕ) : nodeQ (node A) k k = (-1) ^ k * brf A (2 * k) := by
  unfold nodeQ
  rw [range_succ_erase_self]
  have h1 : ∀ j ∈ range k, node A k - node A j = -(br A (k - j) * br A (k + j + 1)) := by
    intro j hj
    have hjk : j ≤ k := (mem_range.mp hj).le
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hjk
    rw [node_sub A j d]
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
theorem nodeQ_mul (A : Kˣ) {k n : ℕ} (hkn : k ≤ n) :
    nodeQ (node A) n k * br A (2 * k + 1) = (-1) ^ k * brf A (n - k) * brf A (n + k + 1) := by
  induction n, hkn using Nat.le_induction with
  | base =>
    rw [nodeQ_self A, Nat.sub_self, show k + k + 1 = 2 * k + 1 by ring, brf_succ]
    simp [brf]; ring
  | succ n hkn ih =>
    rw [nodeQ_succ hkn]
    have hd : node A k - node A (n + 1) = br A (n - k + 1) * br A (n + k + 2) := by
      have := node_sub A k (n - k + 1)
      rw [show k + (n - k + 1) = n + 1 by omega,
        show 2 * k + (n - k + 1) + 1 = n + k + 2 by omega] at this
      rw [← neg_sub, this, neg_neg]
    rw [hd, show n + 1 - k = n - k + 1 by omega, show n + 1 + k + 1 = n + k + 1 + 1 by ring,
      brf_succ, brf_succ]
    linear_combination (br A (n - k + 1) * br A (n + k + 2)) * ih


theorem qfact_mul (hb : IsUnit (br A 1)) (n : ℕ) : qfact A n * br A 1 ^ n = brf A n := by
  induction n with
  | zero => simp [qfact, brf]
  | succ n ih =>
    rw [qfact, prod_range_succ, ← qfact, brf_succ, ← ih, qint]
    linear_combination (qfact A n * br A (n + 1) * br A 1 ^ n) * Ring.inverse_mul_cancel _ hb

theorem isUnit_brf (hA : ∀ n : ℕ, 0 < n → IsUnit (br A n)) (n : ℕ) : IsUnit (brf A n) :=
  IsUnit.prod_iff.2 fun j _ => hA (j + 1) (by omega)

/-- **Formula (33) is the divided difference of `k ↦ μ_{2k}^p` on the nodes `λ_{2k}`.** -/
theorem coeff_eq_dividedDiff (hA : ∀ n : ℕ, 0 < n → IsUnit (br A n)) (n : ℕ) (p : ℤ) :
    coeff A n p = dividedDiff (node A) (fun k => ((mu A (2 * k) ^ p : Kˣ) : K)) n := by
  have hb1 : IsUnit (br A 1) := hA 1 one_pos
  have hbase : (A : K) ^ 2 - (↑A⁻¹ : K) ^ 2 = br A 1 := by simp [br]
  unfold coeff dividedDiff
  rw [hbase, sum_mul]
  refine sum_congr rfl fun k hk => ?_
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le (Nat.lt_succ_iff.mp (mem_range.mp hk))
  have hQ := nodeQ_mul A (Nat.le_add_right k d)
  have e1 := qfact_mul hb1 (k + d + k + 1)
  have e2 := qfact_mul hb1 (k + d - k)
  rw [show k + d - k = d by omega] at hQ e2 ⊢
  -- the two sides agree after multiplication by the unit `{d}! {2k+d+1}! Q`
  have hf1 : IsUnit (qfact A (k + d + k + 1)) :=
    isUnit_of_mul_isUnit_left (e1 ▸ isUnit_brf hA _)
  have hf2 : IsUnit (qfact A d) := isUnit_of_mul_isUnit_left (e2 ▸ isUnit_brf hA _)
  have hq := isUnit_nodeQ (node_sub_isUnit hA) (k + d) k
  obtain ⟨F, hF⟩ := hf1.mul hf2
  obtain ⟨b, hb⟩ := hb1
  obtain ⟨Q, hQ'⟩ := hq
  have hs : ((-1 : K) ^ k) * (-1) ^ k = 1 := neg_one_pow_mul_self k
  have hkey : (Q : K) * br A (2 * k + 1) = (-1) ^ k * (F * (b : K) ^ (2 * (k + d) + 1)) := by
    rw [hQ', hQ, ← e1, ← e2, hF, hb]; ring
  rw [← hF, ← hQ', ← hb, qint, ← hb, Ring.inverse_unit, Ring.inverse_unit, Ring.inverse_unit]
  have h1 : (F : K) * ↑F⁻¹ = 1 := F.mul_inv
  have h2 : (b : K) ^ (2 * (k + d) + 1) * (↑b⁻¹ : K) ^ (2 * (k + d) + 1) = 1 := by
    rw [← mul_pow, Units.mul_inv, one_pow]
  have h3 : (Q : K) * ↑Q⁻¹ = 1 := Q.mul_inv
  have h4 : (-1 : K) ^ k * (br A (2 * k + 1) * (↑b⁻¹ * ↑F⁻¹ * (↑b⁻¹ : K) ^ (2 * (k + d)))) =
      ↑Q⁻¹ := by
    calc _ = (-1 : K) ^ k * (↑Q⁻¹ * (Q * br A (2 * k + 1))) *
          (↑F⁻¹ * (↑b⁻¹ : K) ^ (2 * (k + d) + 1)) := by
          rw [Units.inv_mul_cancel_left]; ring
      _ = ((-1 : K) ^ k * (-1) ^ k) * ↑Q⁻¹ * ((F : K) * ↑F⁻¹) *
          ((b : K) ^ (2 * (k + d) + 1) * (↑b⁻¹ : K) ^ (2 * (k + d) + 1)) := by rw [hkey]; ring
      _ = ↑Q⁻¹ := by rw [hs, h1, h2]; ring
  rw [← h4]; ring

/-! ## §3 — Theorem 3.2 -/

/-- The coefficients (33) solve the evaluation system: `Σ_{n≤m} c_{n,p} Rₙ(λ_{2m}) = μ_{2m}^p`. -/
theorem masbaum_coeff_eval (hA : ∀ n : ℕ, 0 < n → IsUnit (br A n)) (p : ℤ) (m : ℕ) :
    ∑ n ∈ range (m + 1), coeff A n p * R A n (lam A (2 * m)) = ((mu A (2 * m) ^ p : Kˣ) : K) := by
  simp_rw [coeff_eq_dividedDiff hA]
  exact newton_eval (node_sub_isUnit hA) (fun k => ((mu A (2 * k) ^ p : Kˣ) : K)) m

/-- Only the coefficients (33) solve it. -/
theorem masbaum_coeff_unique (hA : ∀ n : ℕ, 0 < n → IsUnit (br A n)) (p : ℤ)
    (d : ℕ → K) (hd : ∀ m, ∑ n ∈ range (m + 1), d n * R A n (lam A (2 * m)) = ((mu A (2 * m) ^ p : Kˣ) : K)) :
    ∀ n, d n = coeff A n p := by
  intro n
  rw [coeff_eq_dividedDiff hA]
  exact newton_unique (node_sub_isUnit hA) _ d hd n

/-- **Masbaum (2003), Theorem 3.2, eq. (33).** Let `A` be a unit of a commutative ring in
which `{n} = A^{2n} - A^{-2n}` is a unit for every `n ≥ 1` (for instance the variable of `ℚ(A)`), and let `p ∈ ℤ`. If a series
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
theorem masbaum_theorem_3_2 (hA : ∀ n : ℕ, 0 < n → IsUnit (br A n)) (p : ℤ) :
    (∀ m, ∑ n ∈ range (m + 1), coeff A n p * R A n (lam A (2 * m)) = ((mu A (2 * m) ^ p : Kˣ) : K)) ∧
      ∀ d : ℕ → K,
        (∀ m, ∑ n ∈ range (m + 1), d n * R A n (lam A (2 * m)) = ((mu A (2 * m) ^ p : Kˣ) : K)) →
          ∀ n, d n = coeff A n p :=
  ⟨masbaum_coeff_eval hA p, masbaum_coeff_unique hA p⟩

end QCalculus.MasbaumTwist

