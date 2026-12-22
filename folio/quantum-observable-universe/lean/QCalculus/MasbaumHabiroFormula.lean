/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QCalculus.MasbaumTwistCoefficient
import QCalculus.MasbaumTwistCoefficients
import Mathlib.Data.Fin.Tuple.NatAntidiagonal

/-!
# Habiro's formula for the coefficients of `ω_p` (Masbaum 2003, Theorem 4.5)

Masbaum, *Skein-theoretical derivation of some formulas of Habiro*, Algebr. Geom. Topol. 3 (2003) 537–556, §4.
With `c_{n,p}` given by (33) (`coeff`) and `c'_{n,p} = {n}! c_{n,p}`, the theorem says that for `p ≥ 1`

  `c'_{n,p} = (-1)ⁿ a^{n(n+3)/2} Σ_k a^{φ(k)} [n; k]`,  `φ(k) = Σ_{i=1}^{p-1} r_i (r_{i-1} + r_i + 2)`,

the sum over `k = (k_1, …, k_p)` with `Σ k_i = n`, `r_i = k_{i+1} + ⋯ + k_p`, `[n; k] = [n]!/([k_1]! ⋯ [k_p]!)`.

The source iterates a skein identity. The proof here is algebraic and has three steps, at `q = a²`:

* `brf_mul_coeff` clears the denominators of (33) and finds the alternating sum `M` of `MasbaumTwistCoefficient`;
* `M_succ_eq_chain'` there turns `M` into the positive iterated sum `chain`;
* `multisum_eq_chain` splits off the first part of `k` and recognises the multi-sum as the same iterated sum.

-- Ref: [masbaum2003] Theorem 4.5, eqs. (45)–(46), p. 552
-/

set_option autoImplicit false

namespace QCalculus.MasbaumTwist
open Finset QOU.QBeta.HabiroTailStar

variable {K : Type*} [Field K] (A : K)

/-- `n(n+1)/2` as a sum, so that no division is needed. -/
def tri : ℕ → ℕ
  | 0 => 0
  | n + 1 => tri n + (n + 1)

theorem two_mul_tri (n : ℕ) : 2 * tri n = n ^ 2 + n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [tri, mul_add, ih]; ring

theorem tri_add (a b : ℕ) : tri (a + b) = tri a + tri b + a * b := by
  have h1 := two_mul_tri (a + b); have h2 := two_mul_tri a; have h3 := two_mul_tri b
  nlinarith

/-- `(q;q)_n = (-1)ⁿ a^{n(n+1)/2} {n}!` at `q = a²`. -/
theorem P0_eq_brf (hA0 : A ≠ 0) (n : ℕ) :
    P ((A ^ 2) ^ 2) 0 n = (-1) ^ n * (A ^ 2) ^ tri n * brf A n := by
  induction n with
  | zero => simp [P, brf, tri]
  | succ n ih =>
    have h : P ((A ^ 2) ^ 2) 0 (n + 1) = P ((A ^ 2) ^ 2) 0 n * (1 - ((A ^ 2) ^ 2) ^ (n + 1)) := by
      rw [P, prod_range_succ, ← P, zero_add]
    have ha : (A ^ 2) ^ (n + 1) * (A ^ 2)⁻¹ ^ (n + 1) = 1 := by
      rw [← mul_pow, mul_inv_cancel₀ (pow_ne_zero 2 hA0), one_pow]
    rw [h, ih, brf_succ, tri, br, pow_add _ (tri n)]
    linear_combination -(-1) ^ n * (A ^ 2) ^ tri n * brf A n * ha

/-- The `q`-binomial at `q = a²` is the symmetric one up to a power of `a`. -/
theorem gaussBinom_mul_brf (hA0 : A ≠ 0) (j l : ℕ) :
    gaussBinom ((A ^ 2) ^ 2) (j + l) j * (brf A j * brf A l) = (A ^ 2) ^ (j * l) * brf A (j + l) := by
  have h := gaussBinom_mul_P0 ((A ^ 2) ^ 2) j l
  rw [P0_eq_brf A hA0, P0_eq_brf A hA0, P0_eq_brf A hA0, tri_add, pow_add _ (tri j + tri l), pow_add _ (tri j),
    pow_add (-1) j] at h
  have h0 : (-1 : K) ^ j * (-1) ^ l * ((A ^ 2) ^ tri j * (A ^ 2) ^ tri l) ≠ 0 := by
    simp [hA0]
  refine mul_left_cancel₀ h0 ?_
  linear_combination h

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

/-- The quantum multinomial `[n]!/([k_1]! ⋯ [k_p]!)`. -/
def qmultinomial {p : ℕ} (n : ℕ) (k : Fin p → ℕ) : K := qfact A n / ∏ i, qfact A (k i)

/-- `Σ_k a^{φ(k)} [n; k]`, over `k = (k_1, …, k_{p+1})` with `Σ k_i = n`. -/
def multisum (p n : ℕ) : K :=
  ∑ k ∈ Finset.Nat.antidiagonalTuple (p + 1) n, (A ^ 2) ^ phi k * qmultinomial A n k

theorem qfact_ne_zero (hA0 : A ≠ 0) (hA : ∀ n : ℕ, 0 < n → A ^ n ≠ 1) (n : ℕ) : qfact A n ≠ 0 := by
  have h := qfact_mul (br_ne_zero hA0 hA one_pos) n
  intro h0; rw [h0, zero_mul] at h; exact brf_ne_zero hA0 hA n h.symm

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

/-- The multi-sum is the iterated sum `chain` at `q = a²`. -/
theorem multisum_eq_chain (hA0 : A ≠ 0) (hA : ∀ n : ℕ, 0 < n → A ^ n ≠ 1) :
    ∀ p n, multisum A p n = chain ((A ^ 2) ^ 2) p n
  | 0, n => by
    rw [multisum, Finset.Nat.antidiagonalTuple_one, sum_singleton, chain, phi, qmultinomial]
    simp [qfact_ne_zero A hA0 hA n]
  | p + 1, n => by
    rw [multisum, sum_antidiagonalTuple_succ, chain]
    refine sum_congr rfl fun j hj => ?_
    rw [← multisum_eq_chain hA0 hA p j, multisum, mul_sum]
    refine sum_congr rfl fun k hk => ?_
    obtain ⟨l, rfl⟩ := Nat.exists_eq_add_of_le (Nat.lt_succ_iff.1 (mem_range.1 hj))
    rw [Finset.Nat.mem_antidiagonalTuple] at hk
    have hb1 : br A 1 ≠ 0 := br_ne_zero hA0 hA one_pos
    have hg := gaussBinom_mul_brf A hA0 j l
    rw [← qfact_mul hb1, ← qfact_mul hb1, ← qfact_mul hb1, pow_add] at hg
    have hg' : gaussBinom ((A ^ 2) ^ 2) (j + l) j * (qfact A j * qfact A l) = (A ^ 2) ^ (j * l) * qfact A (j + l) := by
      refine mul_right_cancel₀ (mul_ne_zero (pow_ne_zero j hb1) (pow_ne_zero l hb1)) ?_
      linear_combination hg
    rw [phi_cons, hk, qmultinomial, qmultinomial, Fin.prod_univ_succ]
    simp only [Fin.cons_zero, Fin.cons_succ, Nat.add_sub_cancel_left]
    have h1 : ∏ i, qfact A (k i) ≠ 0 := prod_ne_zero_iff.2 fun i _ => qfact_ne_zero A hA0 hA _
    have h2 := qfact_ne_zero A hA0 hA l
    rw [mul_div_assoc', mul_div_assoc', mul_div_assoc', div_eq_div_iff (mul_ne_zero h2 h1) h1]
    have e : (A ^ 2) ^ (j * (l + j + j + 2) + phi k) = ((A ^ 2) ^ 2) ^ (j ^ 2 + j) * (A ^ 2) ^ phi k * (A ^ 2) ^ (j * l) := by
      rw [← pow_mul (A ^ 2), ← pow_add, ← pow_add]; congr 1; ring
    rw [e]
    linear_combination -((A ^ 2) ^ 2) ^ (j ^ 2 + j) * (A ^ 2) ^ phi k * (∏ i, qfact A (k i)) * hg'

/-- Formula (33) cleared of denominators, for a power `p ≥ 0` of the twist. -/
theorem brf_mul_coeff (hA0 : A ≠ 0) (hA : ∀ n : ℕ, 0 < n → A ^ n ≠ 1) (n p : ℕ) :
    (A ^ 2) ^ (n ^ 2 + n + 1) * (brf A (2 * n + 1) * coeff A n p) = -M ((A ^ 2) ^ 2) p n := by
  rw [coeff_eq_dividedDiff hA0 hA, dividedDiff, M, mul_sum, mul_sum, ← sum_neg_distrib]
  refine sum_congr rfl fun k hk => ?_
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le (Nat.lt_succ_iff.1 (mem_range.1 hk))
  have hQ := nodeQ_mul (A := A) hA0 (Nat.le_add_right k d)
  have hQ0 : nodeQ (node A) (k + d) k ≠ 0 := nodeQ_ne_zero (node_injective hA0 hA) _ _
  have hg := gaussBinom_mul_brf A hA0 d (2 * k + d + 1)
  rw [show k + d - k = d by omega, show k + d + k + 1 = 2 * k + d + 1 by ring] at hQ
  rw [show k + d - k = d by omega, show 2 * (k + d) + 1 = d + (2 * k + d + 1) by ring]
  have hb := mul_ne_zero (brf_ne_zero hA0 hA d) (brf_ne_zero hA0 hA (2 * k + d + 1))
  have ha : (A ^ 2) ^ (2 * k + 1) * (A ^ 2)⁻¹ ^ (2 * k + 1) = 1 := by
    rw [← mul_pow, mul_inv_cancel₀ (pow_ne_zero 2 hA0), one_pow]
  obtain ⟨c, hc⟩ : ∃ c, k * (k - 1) / 2 = c := ⟨_, rfl⟩
  have hc2 : 2 * c + k = k ^ 2 := by
    have h2 : 2 ∣ k * (k - 1) := (Nat.even_mul_pred_self k).two_dvd
    rw [← hc, Nat.mul_div_cancel' h2]
    rcases k with _ | k
    · rfl
    · simp; ring
  have hmu : mu A (2 * k) ^ (p : ℤ) = ((A ^ 2) ^ 2) ^ (p * (k ^ 2 + k)) := by
    rw [zpow_natCast, mu, pow_mul (-1 : K), neg_one_sq, one_pow, one_mul, ← pow_mul, ← pow_mul, ← pow_mul]
    congr 1; ring
  have he : (A ^ 2) ^ ((k + d) ^ 2 + (k + d) + 1) = (A ^ 2) ^ (2 * k + 1) * (((A ^ 2) ^ 2) ^ c * (A ^ 2) ^ (d * (2 * k + d + 1))) := by
    rw [← pow_mul (A ^ 2), ← pow_add, ← pow_add]; congr 1; nlinarith
  have hs := neg_one_pow_mul_self (K := K) k
  rw [alpha, hc, hmu, he, pow_add ((A ^ 2) ^ 2) c, mul_div_assoc', mul_div_assoc', div_eq_iff hQ0]
  refine mul_right_cancel₀ hb ?_
  have hbd : brf A d * brf A (2 * k + d + 1) = (-1) ^ k * (nodeQ (node A) (k + d) k * br A (2 * k + 1)) := by
    linear_combination -(-1 : K) ^ k * hQ - brf A d * brf A (2 * k + d + 1) * hs
  have hab : (A ^ 2) ^ (2 * k + 1) * br A (2 * k + 1) = -(1 - ((A ^ 2) ^ 2) ^ (2 * k + 1)) := by
    rw [br, mul_sub, ha, ← pow_add, ← pow_mul (A ^ 2) 2, two_mul]; ring
  generalize brf A (d + (2 * k + d + 1)) = B at *
  generalize brf A d * brf A (2 * k + d + 1) = D at *
  generalize ((A ^ 2) ^ 2) ^ (p * (k ^ 2 + k)) = μ
  generalize (A ^ 2) ^ (d * (2 * k + d + 1)) = g at *
  generalize ((A ^ 2) ^ 2) ^ c = u
  generalize (A ^ 2) ^ (2 * k + 1) = v at *
  linear_combination (v * u * g * B * μ) * hbd + (u * g * B * μ * (-1) ^ k * nodeQ (node A) (k + d) k) * hab
    + ((-1) ^ k * u * μ * (1 - ((A ^ 2) ^ 2) ^ (2 * k + 1)) * nodeQ (node A) (k + d) k) * hg

/-- **Habiro's formula** (Masbaum 2003, Theorem 4.5, eq. (46)). For `p ≥ 1` the coefficient `c'_{n,p} = {n}! c_{n,p}` of
`ω_p`, with `c_{n,p}` given by (33), is `(-1)ⁿ a^{n(n+3)/2} Σ_k a^{φ(k)} [n; k]`, the sum over `k = (k_1, …, k_p)`,
`k_i ≥ 0`, `Σ k_i = n`. Here the number of parts is written `p + 1`. In particular `c'_{n,p}` is a Laurent polynomial in `a`.
Cited result: agt-v3-n1-p17-p#theorem:4.5 -/
theorem habiro_theorem_4_5 (hA0 : A ≠ 0) (hA : ∀ n : ℕ, 0 < n → A ^ n ≠ 1) (n p : ℕ) :
    brf A n * coeff A n (p + 1 : ℕ) = (-1) ^ n * (A ^ 2) ^ (n * (n + 3) / 2) *
      ∑ k ∈ Finset.Nat.antidiagonalTuple (p + 1) n, (A ^ 2) ^ phi k * qmultinomial A n k := by
  have ha := pow_ne_zero 2 hA0
  have h1 := brf_mul_coeff A hA0 hA n (p + 1)
  have h2 := P0_add ((A ^ 2) ^ 2) n (n + 1)
  rw [M_succ_eq_chain', ← multisum_eq_chain A hA0 hA] at h1
  rw [show n + (n + 1) = 2 * n + 1 by ring, P0_eq_brf A hA0, P0_eq_brf A hA0] at h2
  have he : (A ^ 2) ^ tri (2 * n + 1) = (A ^ 2) ^ (n ^ 2 + n + 1) * ((A ^ 2) ^ tri n * (A ^ 2) ^ (n * (n + 3) / 2)) := by
    rw [← pow_add, ← pow_add]; congr 1
    have e1 := two_mul_tri (2 * n + 1); have e2 := two_mul_tri n
    have e3 : 2 * (n * (n + 3) / 2) = n * (n + 3) := Nat.mul_div_cancel' (by
      rcases Nat.even_or_odd' n with ⟨m, rfl | rfl⟩
      · exact ⟨m * (2 * m + 3), by ring⟩
      · exact ⟨(2 * m + 1) * (m + 2), by ring⟩)
    nlinarith
  rw [he, pow_succ, pow_mul, neg_one_sq, one_pow, one_mul] at h2
  have hB : brf A (2 * n + 1) ≠ 0 := brf_ne_zero hA0 hA _
  have hs := neg_one_pow_mul_self (K := K) n
  change _ = _ * multisum A p n
  have h3 : (A ^ 2) ^ (n ^ 2 + n + 1) * (A ^ 2) ^ tri n * brf A (2 * n + 1) ≠ 0 :=
    mul_ne_zero (mul_ne_zero (pow_ne_zero _ ha) (pow_ne_zero _ ha)) hB
  refine mul_left_cancel₀ h3 ?_
  linear_combination (A ^ 2) ^ tri n * brf A n * h1 + (-1) ^ n * multisum A p n * h2
    + multisum A p n * P ((A ^ 2) ^ 2) n (n + 1) * (A ^ 2) ^ tri n * brf A n * hs

end QCalculus.MasbaumTwist
