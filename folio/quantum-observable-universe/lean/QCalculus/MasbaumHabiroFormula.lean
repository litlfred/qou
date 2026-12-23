/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QCalculus.MasbaumTwistCoefficient
import Mathlib.Data.Fin.Tuple.NatAntidiagonal

/-!
# Habiro's formula for the coefficients of `ω_p` (Masbaum 2003, Theorem 4.5)

Masbaum, *Skein-theoretical derivation of some formulas of Habiro*, Algebr. Geom. Topol. 3 (2003) 537–556, §4.
With `c_{n,p}` given by (33) (`coeff`) and `c'_{n,p} = {n}! c_{n,p}`, the theorem says that for `p ≥ 1`

  `c'_{n,p} = (-1)ⁿ a^{n(n+3)/2} Σ_k a^{φ(k)} [n; k]`,  `φ(k) = Σ_{i=1}^{p-1} r_i (r_{i-1} + r_i + 2)`,

the sum over `k = (k_1, …, k_p)` with `Σ k_i = n`, `r_i = k_{i+1} + ⋯ + k_p`, `[n; k] = [n]!/([k_1]! ⋯ [k_p]!)`.

The base is any commutative ring in which `a` and the brackets `{j} = aʲ - a⁻ʲ`, `j ≥ 1`, are units; the source has
`ℚ(A)`, `a = A²`. The source iterates a skein identity. The proof here is algebraic and has three steps, at `q = a²`:

* `brf_mul_coeff` clears the denominators of (33) and finds the alternating sum `M` of `MasbaumTwistCoefficient`;
* `M_succ_eq_chain'` there turns `M` into the positive iterated sum `chain`;
* `multisum_eq_chain` splits off the first part of `k` and recognises the multi-sum as the same iterated sum.

-- Ref: [masbaum2003] Theorem 4.5, eqs. (45)–(46), p. 552
-/

set_option autoImplicit false

namespace QCalculus.MasbaumHabiro
open Finset QOU.QBeta.HabiroTailStar QCalculus.MasbaumTwist

variable {R : Type*} [CommRing R] (a : Rˣ)

/-- `{n} = aⁿ - a⁻ⁿ`. -/
def br (n : ℕ) : R := (a : R) ^ n - ((a⁻¹ : Rˣ) : R) ^ n

/-- `{n}! = {1}{2}⋯{n}`. -/
def brf (n : ℕ) : R := ∏ j ∈ range n, br a (j + 1)

theorem brf_succ (n : ℕ) : brf a (n + 1) = brf a n * br a (n + 1) := prod_range_succ _ _

/-- `n(n+1)/2` as a sum, so that no division is needed. -/
def tri : ℕ → ℕ
  | 0 => 0
  | n + 1 => tri n + (n + 1)

theorem two_mul_tri (n : ℕ) : 2 * tri n = n ^ 2 + n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [tri, mul_add, ih]; ring

theorem tri_add (m n : ℕ) : tri (m + n) = tri m + tri n + m * n := by
  have h1 := two_mul_tri (m + n); have h2 := two_mul_tri m; have h3 := two_mul_tri n
  nlinarith

theorem pow_mul_inv_pow (n : ℕ) : (a : R) ^ n * ((a⁻¹ : Rˣ) : R) ^ n = 1 := by
  rw [← mul_pow, Units.mul_inv, one_pow]

theorem pow_mul_br (n : ℕ) : (a : R) ^ n * br a n = -(1 - ((a : R) ^ 2) ^ n) := by
  rw [br, mul_sub, pow_mul_inv_pow]; ring

/-- `(q;q)_n = (-1)ⁿ a^{n(n+1)/2} {n}!` at `q = a²`. -/
theorem P0_eq_brf (n : ℕ) : P ((a : R) ^ 2) 0 n = (-1) ^ n * (a : R) ^ tri n * brf a n := by
  induction n with
  | zero => simp [P, brf, tri]
  | succ n ih =>
    have h : P ((a : R) ^ 2) 0 (n + 1) = P ((a : R) ^ 2) 0 n * (1 - ((a : R) ^ 2) ^ (n + 1)) := by
      rw [P, prod_range_succ, ← P, zero_add]
    rw [h, ih, brf_succ, tri, pow_add _ (tri n)]
    linear_combination (-1) ^ (n + 1) * (a : R) ^ tri n * brf a n * (-pow_mul_br a (n + 1))

/-- The `q`-binomial at `q = a²` is the symmetric one up to a power of `a`. -/
theorem gaussBinom_mul_brf (j l : ℕ) :
    gaussBinom ((a : R) ^ 2) (j + l) j * (brf a j * brf a l) = (a : R) ^ (j * l) * brf a (j + l) := by
  have h := gaussBinom_mul_P0 ((a : R) ^ 2) j l
  rw [P0_eq_brf, P0_eq_brf, P0_eq_brf, tri_add, pow_add _ (tri j + tri l), pow_add _ (tri j), pow_add (-1) j] at h
  have h0 : IsUnit ((-1 : R) ^ j * (-1) ^ l * ((a : R) ^ tri j * (a : R) ^ tri l)) := by
    refine ((isUnit_one.neg.pow j).mul (isUnit_one.neg.pow l)).mul ((a.isUnit.pow _).mul (a.isUnit.pow _))
  refine h0.mul_left_cancel ?_
  linear_combination h

/-! ### The multi-sum -/

/-- `r_i = k_{i+1} + ⋯ + k_p`; with the indices of `k` starting at `0`, the sum of the `k_j`, `j ≥ i`. -/
def rest {p : ℕ} (k : Fin p → ℕ) (i : Fin p) : ℕ := ∑ j ∈ Ici i, k j

/-- Masbaum's exponent (45), `φ(k) = Σ_{i=1}^{p-1} r_i (r_{i-1} + r_i + 2)`, for `k` with `p + 1` parts. -/
def phi {p : ℕ} (k : Fin (p + 1) → ℕ) : ℕ :=
  ∑ i : Fin p, rest k i.succ * (rest k i.castSucc + rest k i.succ + 2)

theorem rest_zero {p : ℕ} (k : Fin (p + 1) → ℕ) : rest k 0 = ∑ j, k j := by
  unfold rest; congr 1; ext j; simp

theorem rest_cons_succ {p : ℕ} (x : ℕ) (k : Fin p → ℕ) (i : Fin p) :
    rest (Fin.cons x k : Fin (p + 1) → ℕ) i.succ = rest k i := by
  unfold rest
  rw [← Fin.map_succEmb_Ici, sum_map]
  simp

theorem phi_cons {p : ℕ} (x : ℕ) (k : Fin (p + 1) → ℕ) :
    phi (Fin.cons x k : Fin (p + 2) → ℕ) = (∑ j, k j) * ((x + ∑ j, k j) + (∑ j, k j) + 2) + phi k := by
  have h0 : ∑ j, (Fin.cons x k : Fin (p + 2) → ℕ) j = x + ∑ j, k j := by rw [Fin.sum_univ_succ]; simp
  rw [phi, Fin.sum_univ_succ, Fin.castSucc_zero, rest_cons_succ, rest_zero, rest_zero, h0, phi]
  refine congrArg₂ _ rfl (sum_congr rfl fun i _ => ?_)
  rw [rest_cons_succ, Fin.castSucc_succ, rest_cons_succ]

/-- The first part of `k` split off. -/
theorem sum_antidiagonalTuple_succ {S : Type*} [AddCommMonoid S] (p n : ℕ) (f : (Fin (p + 1) → ℕ) → S) :
    ∑ k ∈ Finset.Nat.antidiagonalTuple (p + 1) n, f k =
      ∑ j ∈ range (n + 1), ∑ k ∈ Finset.Nat.antidiagonalTuple p j, f (Fin.cons (n - j) k) := by
  rw [sum_sigma']
  symm
  refine sum_nbij' (fun x => Fin.cons (n - x.1) x.2) (fun k => ⟨∑ i, Fin.tail k i, Fin.tail k⟩) ?_ ?_ ?_ ?_ ?_
  · rintro ⟨j, k⟩ h
    simp only [mem_sigma, mem_range, Finset.Nat.mem_antidiagonalTuple] at h ⊢
    rw [Fin.sum_univ_succ]; simp only [Fin.cons_zero, Fin.cons_succ]; omega
  · intro k h
    simp only [mem_sigma, mem_range, Finset.Nat.mem_antidiagonalTuple] at h ⊢
    rw [Fin.sum_univ_succ] at h
    refine ⟨?_, trivial⟩
    simp only [Fin.tail]; omega
  · rintro ⟨j, k⟩ h
    simp only [mem_sigma, mem_range, Finset.Nat.mem_antidiagonalTuple] at h
    obtain ⟨-, rfl⟩ := h
    simp
  · intro k h
    simp only [Finset.Nat.mem_antidiagonalTuple] at h
    rw [Fin.sum_univ_succ] at h
    have : n - ∑ i, Fin.tail k i = k 0 := by simp only [Fin.tail]; omega
    simp only [this, Fin.cons_self_tail]
  · rintro ⟨j, k⟩ _; rfl

/-! ### Inverting the brackets

From here on the brackets `{1}, {2}, …` are units, `b j = {j+1}`, as they are in `ℚ(a)`. -/

variable (b : ℕ → Rˣ)

/-- The quantum factorial `[n]! = [1]⋯[n]`, `[j] = {j}/{1}`, as a unit. -/
def qfact (n : ℕ) : Rˣ := ∏ j ∈ range n, b j * (b 0)⁻¹

/-- The quantum multinomial `[n]!/([k_1]! ⋯ [k_p]!)`. -/
def qmultinomial {p : ℕ} (n : ℕ) (k : Fin p → ℕ) : R := ((qfact b n * (∏ i, qfact b (k i))⁻¹ : Rˣ) : R)

/-- The twist eigenvalue at even colours, `μ_{2k} = a^{2k²+2k}`. -/
def mu (k : ℕ) : R := (a : R) ^ (2 * k ^ 2 + 2 * k)

/-- Masbaum's coefficient (33), `c_{n,p} = {1}^{-2n} Σ_{k ≤ n} (-1)ᵏ μ_{2k}^p [2k+1]/([n+k+1]! [n-k]!)`. -/
def coeff (n p : ℕ) : R :=
  (((b 0 ^ (2 * n))⁻¹ : Rˣ) : R) * ∑ k ∈ range (n + 1),
    (-1) ^ k * mu a k ^ p * (br a (2 * k + 1) * ((b 0)⁻¹ : Rˣ)) * (((qfact b (n + k + 1) * qfact b (n - k))⁻¹ : Rˣ) : R)

variable {a b} (hb : ∀ j, (b j : R) = br a (j + 1))
include hb

theorem qfact_mul (n : ℕ) : (qfact b n : R) * (b 0 : R) ^ n = brf a n := by
  have : ((qfact b n * b 0 ^ n : Rˣ) : R) = brf a n := by
    rw [qfact, prod_mul_distrib, prod_const, card_range, inv_pow, inv_mul_cancel_right, brf, Units.coe_prod]
    exact prod_congr rfl fun j _ => hb j
  rwa [Units.val_mul, Units.val_pow_eq_pow_val] at this

theorem brf_isUnit (n : ℕ) : IsUnit (brf a n) := by
  rw [← qfact_mul hb]; exact (qfact b n).isUnit.mul ((b 0).isUnit.pow n)

theorem gaussBinom_mul_qfact (j l : ℕ) :
    gaussBinom ((a : R) ^ 2) (j + l) j * ((qfact b j : R) * qfact b l) = (a : R) ^ (j * l) * qfact b (j + l) := by
  have hg := gaussBinom_mul_brf a j l
  rw [← qfact_mul hb, ← qfact_mul hb, ← qfact_mul hb, pow_add] at hg
  refine (((b 0).isUnit.pow j).mul ((b 0).isUnit.pow l)).mul_right_cancel ?_
  linear_combination hg

/-- The multi-sum `Σ_k a^{φ(k)} [n; k]` is the iterated sum `chain` at `q = a²`. -/
theorem multisum_eq_chain : ∀ p n, ∑ k ∈ Finset.Nat.antidiagonalTuple (p + 1) n, (a : R) ^ phi k * qmultinomial b n k
      = chain ((a : R) ^ 2) p n
  | 0, n => by
    rw [Finset.Nat.antidiagonalTuple_one, sum_singleton, chain, phi, qmultinomial]
    simp
  | p + 1, n => by
    rw [sum_antidiagonalTuple_succ, chain]
    refine sum_congr rfl fun j hj => ?_
    rw [← multisum_eq_chain p j, mul_sum]
    refine sum_congr rfl fun k hk => ?_
    obtain ⟨l, rfl⟩ := Nat.exists_eq_add_of_le (Nat.lt_succ_iff.1 (mem_range.1 hj))
    rw [Finset.Nat.mem_antidiagonalTuple] at hk
    have hg := gaussBinom_mul_qfact hb j l
    rw [phi_cons, hk, qmultinomial, qmultinomial, Fin.prod_univ_succ]
    simp only [Fin.cons_zero, Fin.cons_succ, Nat.add_sub_cancel_left]
    generalize ∏ i, qfact b (k i) = D
    have e : (a : R) ^ (j * (l + j + j + 2) + phi k) = ((a : R) ^ 2) ^ (j ^ 2 + j) * (a : R) ^ phi k * (a : R) ^ (j * l) := by
      rw [← pow_mul (a : R), ← pow_add, ← pow_add]; congr 1; ring
    rw [e]
    refine ((qfact b l).isUnit.mul D.isUnit).mul_right_cancel ?_
    simp only [mul_inv, Units.val_mul]
    linear_combination (-((a : R) ^ 2) ^ (j ^ 2 + j) * (a : R) ^ phi k * ((D⁻¹ : Rˣ) : R) * D) * hg
      + ((a : R) ^ 2) ^ (j ^ 2 + j) * (a : R) ^ phi k * (a : R) ^ (j * l) * qfact b (j + l) * ((D⁻¹ : Rˣ) : R) * D * (qfact b l).inv_mul

/-- Formula (33) with the denominators cleared. -/
theorem brf_mul_coeff (n p : ℕ) :
    (a : R) ^ (n ^ 2 + n + 1) * (brf a (2 * n + 1) * coeff a b n p) = -M ((a : R) ^ 2) p n := by
  rw [coeff, M, mul_sum, mul_sum, mul_sum, ← sum_neg_distrib]
  refine sum_congr rfl fun k hk => ?_
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le (Nat.lt_succ_iff.1 (mem_range.1 hk))
  have hg := gaussBinom_mul_qfact hb d (2 * k + d + 1)
  have hB := qfact_mul hb (d + (2 * k + d + 1))
  rw [show k + d - k = d by omega, show k + d + k + 1 = 2 * k + d + 1 by ring, show 2 * (k + d) + 1 = d + (2 * k + d + 1) by ring]
  have hab := pow_mul_br a (2 * k + 1)
  obtain ⟨c, hc⟩ : ∃ c, k * (k - 1) / 2 = c := ⟨_, rfl⟩
  have hc2 : 2 * c + k = k ^ 2 := by
    have h2 : 2 ∣ k * (k - 1) := (Nat.even_mul_pred_self k).two_dvd
    rw [← hc, Nat.mul_div_cancel' h2]
    rcases k with _ | k
    · rfl
    · simp; ring
  have hmu : mu a k ^ p = ((a : R) ^ 2) ^ (p * (k ^ 2 + k)) := by
    rw [mu, ← pow_mul, ← pow_mul]; congr 1; ring
  have he : (a : R) ^ ((k + d) ^ 2 + (k + d) + 1) = (a : R) ^ (2 * k + 1) * (((a : R) ^ 2) ^ c * (a : R) ^ (d * (2 * k + d + 1))) := by
    rw [← pow_mul (a : R), ← pow_add, ← pow_add]; congr 1; nlinarith
  have hB' : brf a (d + (2 * k + d + 1)) * (((b 0 ^ (2 * (k + d)))⁻¹ : Rˣ) : R) * ((b 0)⁻¹ : Rˣ) = qfact b (d + (2 * k + d + 1)) := by
    rw [← hB, show d + (2 * k + d + 1) = 2 * (k + d) + 1 by ring, ← Units.val_pow_eq_pow_val, ← Units.val_mul, ← Units.val_mul,
      ← Units.val_mul, pow_succ]
    congr 1; group
  rw [alpha, hc, hmu, he, pow_add ((a : R) ^ 2) c]
  refine ((qfact b d).isUnit.mul (qfact b (2 * k + d + 1)).isUnit).mul_right_cancel ?_
  have hu : (((qfact b (2 * k + d + 1) * qfact b d)⁻¹ : Rˣ) : R) * ((qfact b d : R) * qfact b (2 * k + d + 1)) = 1 := by
    rw [← Units.val_mul, ← Units.val_mul, mul_comm (qfact b d), inv_mul_cancel, Units.val_one]
  generalize (qfact b (d + (2 * k + d + 1)) : R) = B at *
  generalize (qfact b d : R) * qfact b (2 * k + d + 1) = D at *
  generalize ((a : R) ^ 2) ^ (p * (k ^ 2 + k)) = μ
  generalize (a : R) ^ (d * (2 * k + d + 1)) = g at *
  generalize ((a : R) ^ 2) ^ c = u
  generalize (a : R) ^ (2 * k + 1) = v at *
  generalize (((qfact b (2 * k + d + 1) * qfact b d)⁻¹ : Rˣ) : R) = E at *
  generalize brf a (d + (2 * k + d + 1)) = B0 at *
  generalize (((b 0 ^ (2 * (k + d)))⁻¹ : Rˣ) : R) = x at *
  generalize (((b 0)⁻¹ : Rˣ) : R) = y at *
  linear_combination (v * u * g * (-1) ^ k * μ * br a (2 * k + 1) * E * D) * hB' + (v * u * g * (-1) ^ k * μ * br a (2 * k + 1) * B) * hu
    + (u * g * B * μ * (-1) ^ k) * hab + ((-1) ^ k * u * μ * (1 - ((a : R) ^ 2) ^ (2 * k + 1))) * hg

/-- **Habiro's formula** (Masbaum 2003, Theorem 4.5, eq. (46)). For `p ≥ 1` the coefficient `c'_{n,p} = {n}! c_{n,p}` of
`ω_p`, with `c_{n,p}` given by (33), is `(-1)ⁿ a^{n(n+3)/2} Σ_k a^{φ(k)} [n; k]`, the sum over `k = (k_1, …, k_p)`,
`k_i ≥ 0`, `Σ k_i = n`. The number of parts is written `p + 1` here. It holds in every commutative ring in which `a` and
the brackets `{j} = aʲ - a⁻ʲ`, `j ≥ 1`, are units, such as `ℚ(a)`.
Cited result: agt-v3-n1-p17-p#theorem:4.5 -/
theorem habiro_theorem_4_5 (n p : ℕ) :
    brf a n * coeff a b n (p + 1) = (-1) ^ n * (a : R) ^ (n * (n + 3) / 2) *
      ∑ k ∈ Finset.Nat.antidiagonalTuple (p + 1) n, (a : R) ^ phi k * qmultinomial b n k := by
  have h1 := brf_mul_coeff hb n (p + 1)
  have h2 := P0_add ((a : R) ^ 2) n (n + 1)
  rw [M_succ_eq_chain', ← multisum_eq_chain hb] at h1
  generalize ∑ k ∈ Finset.Nat.antidiagonalTuple (p + 1) n, (a : R) ^ phi k * qmultinomial b n k = W at *
  rw [show n + (n + 1) = 2 * n + 1 by ring, P0_eq_brf, P0_eq_brf] at h2
  have he : (a : R) ^ tri (2 * n + 1) = (a : R) ^ (n ^ 2 + n + 1) * ((a : R) ^ tri n * (a : R) ^ (n * (n + 3) / 2)) := by
    rw [← pow_add, ← pow_add]; congr 1
    have e1 := two_mul_tri (2 * n + 1); have e2 := two_mul_tri n
    have e3 : 2 * (n * (n + 3) / 2) = n * (n + 3) := Nat.mul_div_cancel' (by
      rcases Nat.even_or_odd' n with ⟨m, rfl | rfl⟩
      · exact ⟨m * (2 * m + 3), by ring⟩
      · exact ⟨(2 * m + 1) * (m + 2), by ring⟩)
    nlinarith
  rw [he, pow_succ, pow_mul, neg_one_sq, one_pow, one_mul] at h2
  have hs : (-1 : R) ^ n * (-1) ^ n = 1 := by rw [← mul_pow, neg_one_mul, neg_neg, one_pow]
  have h3 : IsUnit ((a : R) ^ (n ^ 2 + n + 1) * (a : R) ^ tri n * brf a (2 * n + 1)) :=
    ((a.isUnit.pow _).mul (a.isUnit.pow _)).mul (brf_isUnit hb _)
  refine h3.mul_left_cancel ?_
  linear_combination (a : R) ^ tri n * brf a n * h1 + (-1) ^ n * W * h2
    + W * P ((a : R) ^ 2) n (n + 1) * (a : R) ^ tri n * brf a n * hs

end QCalculus.MasbaumHabiro
