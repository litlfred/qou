/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.Tactic

/-!
# The enstrophy of the `q`-deformed cascade spectrum

* `enstrophy_cube_bounds`: for the spectrum `[k]^(-5/3) k / [k]` cut off at `N` modes with
  `q^N ≤ R`, the enstrophy `S` satisfies `N⁴ ≤ 16 R² S³` and `S³ ≤ N⁴`.
* `depth_bounds`: if `N` is the largest depth with `q^N ≤ R`, then `N` is of order `1/(q-1)`.
* `transfer_le`: the transfer rate between neighbouring modes is at most `[k+1]^(-1/3)`.

Together: `S` has exact order `(q-1)^(-4/3)` as `q → 1`, with no logarithm of `q - 1`.
Cube roots enter as elements with a given cube. Over an ordered commutative ring.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.CascadeClosure

open Finset

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The balanced quantum integer `∑_{j < k} q^(k-1-j) p^j`, where `p` is the inverse
of `q`. -/
def qNum (q p : K) (k : ℕ) : K := ∑ j ∈ range k, q ^ (k - 1 - j) * p ^ j

theorem le_qNum {q p : K} (q0 : 0 < q) (p0 : 0 < p) (hqp : q * p = 1) (k : ℕ) :
    (k : K) ≤ qNum q p k := by
  have h2 : 2 * (k : K) ≤ 2 * qNum q p k := by
    have r : qNum q p k = ∑ j ∈ range k, q ^ j * p ^ (k - 1 - j) := by
      rw [qNum, ← sum_range_reflect]
      refine sum_congr rfl fun j hj => ?_
      rw [mem_range] at hj
      rw [show k - 1 - (k - 1 - j) = j by omega]
    calc 2 * (k : K) = ∑ _j ∈ range k, (2 : K) := by simp [mul_comm]
      _ ≤ ∑ j ∈ range k, (q ^ (k - 1 - j) * p ^ j + q ^ j * p ^ (k - 1 - j)) := by
          refine sum_le_sum fun j _ => ?_
          set x := q ^ (k - 1 - j) * p ^ j with hx
          set y := q ^ j * p ^ (k - 1 - j) with hy
          have x0 : 0 < x := by positivity
          have y0 : 0 < y := by positivity
          have hxy : x * y = 1 := by
            have : x * y = (q * p) ^ (k - 1 - j) * (q * p) ^ j := by
              rw [hx, hy, mul_pow, mul_pow]; ring
            rw [this, hqp, one_pow, one_pow, one_mul]
          refine le_of_pow_le_pow_left₀ (n := 2) (by norm_num) (by positivity) ?_
          nlinarith [sq_nonneg (x - y)]
      _ = 2 * qNum q p k := by rw [sum_add_distrib, ← r, ← qNum]; ring
  linarith

theorem qNum_le {q p R : K} (hq : 1 ≤ q) (p0 : 0 < p) (hqp : q * p = 1) {k N : ℕ}
    (hk : k ≤ N) (hR : q ^ N ≤ R) : qNum q p k ≤ R * k := by
  have q0 : 0 < q := by linarith
  have p1 : p ≤ 1 := by nlinarith
  calc qNum q p k ≤ ∑ _j ∈ range k, R := by
        refine sum_le_sum fun j _ => ?_
        have h1 : q ^ (k - 1 - j) ≤ q ^ N := pow_le_pow_right₀ hq (by omega)
        have h2 : p ^ j ≤ 1 := pow_le_one₀ p0.le p1
        calc q ^ (k - 1 - j) * p ^ j ≤ q ^ N * 1 := by gcongr
          _ ≤ R := by rwa [mul_one]
    _ = R * k := by simp [mul_comm]

/-- **The enstrophy of the cascade spectrum.** Let `c_k` be the inverse cube root of `[k]_q`
and `b_k` the cube root of `k`, so that `k c_k²` is `[k]_q² E_q(k)` for the spectrum
`E_q(k) = [k]_q^(-5/3) k [k]_q^(-1)`. If `q^N ≤ R`, the sum `S` over `1 ≤ k ≤ N` satisfies
`N⁴ ≤ 16 R² S³` and `S³ ≤ N⁴`. -/
theorem enstrophy_cube_bounds {q p R : K} (hq : 1 ≤ q) (p0 : 0 < p) (hqp : q * p = 1)
    {N : ℕ} (hR : q ^ N ≤ R) {c b : ℕ → K} (hb : ∀ k, 0 ≤ b k)
    (hc3 : ∀ k, 1 ≤ k → c k ^ 3 * qNum q p k = 1) (hb3 : ∀ k, b k ^ 3 = k) :
    (N : K) ^ 4 ≤ 16 * R ^ 2 * (∑ k ∈ Icc 1 N, k * c k ^ 2) ^ 3 ∧
      (∑ k ∈ Icc 1 N, k * c k ^ 2) ^ 3 ≤ (N : K) ^ 4 := by
  have q0 : 0 < q := by linarith
  have tnn : ∀ k : ℕ, 0 ≤ (k : K) * c k ^ 2 := fun k => by positivity
  have tcube : ∀ k : ℕ, 1 ≤ k → ((k : K) * c k ^ 2) ^ 3 * qNum q p k ^ 2 = k ^ 3 := fun k h => by
    linear_combination (k : K) ^ 3 * (c k ^ 3 * qNum q p k + 1) * hc3 k h
  constructor
  · -- the modes `k` with `N ≤ 2 k` already give the lower bound
    have low : ∀ k ∈ Icc 1 N, N ≤ 2 * k → (N : K) ≤ 2 * R ^ 2 * ((k : K) * c k ^ 2) ^ 3 := by
      intro k hk h2
      rw [mem_Icc] at hk
      have k0 : (0 : K) < k := by exact_mod_cast hk.1
      have qk : 0 ≤ qNum q p k := k0.le.trans (le_qNum q0 p0 hqp k)
      have hN : (N : K) ≤ 2 * k := by exact_mod_cast h2
      have hk1 : (k : K) ≤ R ^ 2 * ((k : K) * c k ^ 2) ^ 3 := by
        refine le_of_mul_le_mul_right ?_ (pow_pos k0 2)
        have := tnn k
        calc (k : K) * k ^ 2 = ((k : K) * c k ^ 2) ^ 3 * qNum q p k ^ 2 := by
              rw [tcube k hk.1]; ring
          _ ≤ ((k : K) * c k ^ 2) ^ 3 * (R * k) ^ 2 := by
              gcongr; exact qNum_le hq p0 hqp hk.2 hR
          _ = _ := by ring
      linarith
    rcases Nat.eq_zero_or_pos N with rfl | hN
    · simp
    set M := (N + 1) / 2 with hM
    set m := (Icc 1 N).filter (fun k => N ≤ 2 * k) with hm
    have hMmem : M ∈ Icc 1 N := mem_Icc.2 ⟨by omega, by omega⟩
    -- the smallest of these terms
    obtain ⟨k₀, hk₀, hmin⟩ := exists_min_image m (fun k => (k : K) * c k ^ 2)
      ⟨M, mem_filter.2 ⟨hMmem, by omega⟩⟩
    have hcard : N ≤ 2 * m.card := by
      have : Icc M N ⊆ m := fun k hk => by
        rw [mem_Icc] at hk
        exact mem_filter.2 ⟨mem_Icc.2 ⟨by omega, hk.2⟩, by omega⟩
      have := card_le_card this
      rw [Nat.card_Icc] at this; omega
    have hsum : (m.card : K) * ((k₀ : K) * c k₀ ^ 2) ≤ ∑ k ∈ Icc 1 N, k * c k ^ 2 := by
      rw [← nsmul_eq_mul]
      exact (card_nsmul_le_sum m _ _ hmin).trans
        (sum_le_sum_of_subset_of_nonneg (filter_subset _ _) fun k _ _ => tnn k)
    have hk₀' := mem_filter.1 hk₀
    have l0 := low k₀ hk₀'.1 hk₀'.2
    have hc : (N : K) ≤ 2 * m.card := by exact_mod_cast hcard
    have N0 : (0 : K) ≤ N := Nat.cast_nonneg N
    calc (N : K) ^ 4 = N ^ 3 * N := by ring
      _ ≤ (2 * m.card) ^ 3 * (2 * R ^ 2 * ((k₀ : K) * c k₀ ^ 2) ^ 3) := by gcongr
      _ = 16 * R ^ 2 * (m.card * ((k₀ : K) * c k₀ ^ 2)) ^ 3 := by ring
      _ ≤ _ := by
        have := mul_nonneg (Nat.cast_nonneg (α := K) m.card) (tnn k₀)
        gcongr
  · have up : ∀ k ∈ Icc 1 N, (k : K) * c k ^ 2 ≤ b N := by
      intro k hk
      rw [mem_Icc] at hk
      have k0 : (0 : K) < k := by exact_mod_cast hk.1
      have hkN : (k : K) ≤ N := by exact_mod_cast hk.2
      refine le_of_pow_le_pow_left₀ (n := 3) (by norm_num) (hb N) ?_
      rw [hb3]
      refine le_trans (le_of_mul_le_mul_right ?_ (pow_pos k0 2)) hkN
      have := tnn k
      calc ((k : K) * c k ^ 2) ^ 3 * k ^ 2 ≤ ((k : K) * c k ^ 2) ^ 3 * qNum q p k ^ 2 := by
            gcongr; exact le_qNum q0 p0 hqp k
        _ = (k : K) * k ^ 2 := by rw [tcube k hk.1]; ring
    have := sum_le_card_nsmul _ _ _ up
    rw [Nat.card_Icc, Nat.add_sub_cancel, nsmul_eq_mul] at this
    calc (∑ k ∈ Icc 1 N, (k : K) * c k ^ 2) ^ 3 ≤ (N * b N) ^ 3 := by
          have := sum_nonneg fun k (_ : k ∈ Icc 1 N) => tnn k
          gcongr
      _ = (N : K) ^ 4 := by rw [mul_pow, hb3]; ring

/-- **The cascade depth is of order `1 / (q - 1)`.** If `q^N ≤ R < q^(N+1)` with `R ≥ 2`,
then `1/2 < (N + 1)(q - 1)` and `N (q - 1) ≤ R - 1`. -/
theorem depth_bounds {q R : K} (hq : 1 < q) (hR2 : 2 ≤ R) {N : ℕ} (h1 : q ^ N ≤ R)
    (h2 : R < q ^ (N + 1)) : 1 < 2 * ((N + 1 : ℕ) * (q - 1)) ∧ N * (q - 1) ≤ R - 1 := by
  constructor
  · by_contra h
    rw [not_lt] at h
    have key : ∀ m : ℕ, 2 * ((m : K) * (q - 1)) ≤ 1 → q ^ m * (1 - m * (q - 1)) ≤ 1 := by
      intro m
      induction m with
      | zero => intro _; simp
      | succ m ih =>
        intro hm
        push_cast at hm ⊢
        have e : 0 < q - 1 := by linarith
        have hm' : 2 * ((m : K) * (q - 1)) ≤ 1 := by nlinarith
        have hp : 0 < q ^ m := by positivity
        have step : q * (1 - (m + 1) * (q - 1)) ≤ 1 - m * (q - 1) := by
          have : 0 ≤ (m : K) * (q - 1) * (q - 1) := by positivity
          nlinarith [sq_nonneg (q - 1)]
        calc q ^ (m + 1) * (1 - (m + 1) * (q - 1))
            = q ^ m * (q * (1 - (m + 1) * (q - 1))) := by ring
          _ ≤ q ^ m * (1 - m * (q - 1)) := by gcongr
          _ ≤ 1 := ih hm'
    have := key (N + 1) h
    have hp : 0 < q ^ (N + 1) := by positivity
    nlinarith
  · have := one_add_mul_le_pow (a := q - 1) (by linarith) N
    rw [add_sub_cancel] at this
    linarith

/-- The transfer rate `([k+1]^(2/3) - [k]^(2/3)) / ([k+1] - [k])` is at most `[k+1]^(-1/3)`,
with the denominators cleared: `a³ = [k+1]` and `b³ = [k]`. -/
theorem transfer_le {a b : K} (hb : 0 ≤ b) (hab : b ≤ a) :
    a * (a ^ 2 - b ^ 2) ≤ a ^ 3 - b ^ 3 := by
  nlinarith [mul_nonneg (pow_nonneg hb 2) (sub_nonneg.2 hab)]

/-- The spectrum falls from the first mode to the second: `[2]^(-5/3) < [1]^(-5/3)`, where
`c_k` is the inverse cube root of `[k]`. -/
theorem gap_pos {q p : K} (q0 : 0 < q) (p0 : 0 < p) (hqp : q * p = 1) {c : ℕ → K}
    (hc3 : ∀ k, 1 ≤ k → c k ^ 3 * qNum q p k = 1) : c 2 ^ 5 < c 1 ^ 5 := by
  have h1 : c 1 ^ 3 = 1 := by simpa [qNum] using hc3 1 le_rfl
  have h2 := hc3 2 (by norm_num)
  have h2' := le_qNum q0 p0 hqp 2
  have c1 : c 1 = 1 := by nlinarith [sq_nonneg (c 1 + 1), sq_nonneg (c 1 - 1), sq_nonneg (c 1)]
  have c2 : 0 < c 2 := by
    by_contra h
    rw [not_lt] at h
    have : c 2 ^ 3 ≤ 0 := by nlinarith [sq_nonneg (c 2), mul_nonneg (sq_nonneg (c 2)) (neg_nonneg.2 h)]
    push_cast at h2'; nlinarith
  have c2' : c 2 < 1 := by
    by_contra h
    rw [not_lt] at h
    have : 1 ≤ c 2 ^ 3 := one_le_pow₀ h
    push_cast at h2'; nlinarith
  rw [c1, one_pow]
  exact pow_lt_one₀ c2.le c2' (by norm_num)

/-- **The cascade spectrum, in one statement**: the size of the enstrophy, the order of the
depth, the bound on the transfer rate, the gap, and the value `[k] = k` at `q = 1`. -/
theorem cascade_enstrophy {q p R : K} (hq : 1 < q) (p0 : 0 < p) (hqp : q * p = 1) {N : ℕ}
    (hR2 : 2 ≤ R) (h1 : q ^ N ≤ R) (h2 : R < q ^ (N + 1)) {c b : ℕ → K} (hb : ∀ k, 0 ≤ b k)
    (hc3 : ∀ k, 1 ≤ k → c k ^ 3 * qNum q p k = 1) (hb3 : ∀ k, b k ^ 3 = k) :
    ((N : K) ^ 4 ≤ 16 * R ^ 2 * (∑ k ∈ Icc 1 N, k * c k ^ 2) ^ 3 ∧
      (∑ k ∈ Icc 1 N, k * c k ^ 2) ^ 3 ≤ (N : K) ^ 4) ∧
    (1 < 2 * ((N + 1 : ℕ) * (q - 1)) ∧ N * (q - 1) ≤ R - 1) ∧
    (∀ x y : K, 0 ≤ y → y ≤ x → x * (x ^ 2 - y ^ 2) ≤ x ^ 3 - y ^ 3) ∧
    c 2 ^ 5 < c 1 ^ 5 ∧ ∀ k : ℕ, qNum (1 : K) 1 k = k :=
  ⟨enstrophy_cube_bounds hq.le p0 hqp h1 hb hc3 hb3, depth_bounds hq hR2 h1 h2,
    fun _ _ => transfer_le, gap_pos (hq.trans' one_pos) p0 hqp hc3, fun k => by simp [qNum]⟩

end QOU.FluidDynamics.CascadeClosure
