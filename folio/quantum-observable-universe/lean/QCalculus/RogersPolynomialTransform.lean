import QCalculus.MasbaumTwistCoefficient

/-!
# Two expansions of a Rogers polynomial, over a commutative ring

Write `(x)_n = ∏_{t<n} (1 - x Qᵗ)` and `[M; k]` for the Gauss binomial in `Q`. For every commutative
ring and all `Q, β, z` in it,

  `Q^{C(M,2)} βᴹ Σ_k [M; k] (β)_k (β)_{M-k} zᵏ = Σ_l (-1)ˡ [M; l] Q^{C(M-l,2)} (β)_l (β z)_l (β² Qˡ)_{M-l}`

(`rogers_transform`). The left side is, up to a factor, the continuous `q`-ultraspherical polynomial of
Rogers; the right side is its terminating `₃φ₂` expansion. No division and no power series occur.

The proof expands `(β z)_l` by Cauchy's `q`-binomial theorem (`H_eq`) and exchanges the sums. The inner
sum is the `q`-Chu–Vandermonde sum `vandermonde`, proved by induction from the two Pascal terms.

-- Ref: [gasper-rahman-2004] Gasper–Rahman, Basic Hypergeometric Series, (1.5.3) and §7.4
-/

set_option autoImplicit false

namespace QCalculus.Rogers

open Finset QOU.QBeta.HabiroTailStar QCalculus.MasbaumTwist

variable {R : Type*} [CommRing R]

/-- `(x; Q)_n = ∏_{t<n} (1 - x Qᵗ)`. -/
def poch (Q x : R) (n : ℕ) : R := ∏ t ∈ range n, (1 - x * Q ^ t)

@[simp] theorem poch_zero (Q x : R) : poch Q x 0 = 1 := by simp [poch]

theorem poch_succ (Q x : R) (n : ℕ) : poch Q x (n + 1) = poch Q x n * (1 - x * Q ^ n) :=
  prod_range_succ _ _

theorem poch_succ' (Q x : R) (n : ℕ) : poch Q x (n + 1) = (1 - x) * poch Q (x * Q) n := by
  rw [poch, prod_range_succ', pow_zero, mul_one, mul_comm, poch]
  congr 1
  exact prod_congr rfl fun t _ => by rw [pow_succ']; ring

theorem poch_add (Q x : R) (k j : ℕ) : poch Q x (k + j) = poch Q x k * poch Q (x * Q ^ k) j := by
  rw [poch, prod_range_add, poch, poch]
  congr 1
  exact prod_congr rfl fun t _ => by rw [pow_add]; ring

/-- **`q`-Chu–Vandermonde**, with no negative power:
`Σ_j (-1)ʲ [m; j] Q^{C(m-j,2)} (x)_j (x y Qʲ)_{m-j} = Q^{C(m,2)} xᵐ (y)_m`. -/
theorem vandermonde (Q : R) : ∀ (m : ℕ) (x y : R),
    ∑ j ∈ range (m + 1), (-1) ^ j * gaussBinom Q m j * Q ^ (m - j).choose 2 * poch Q x j
        * poch Q (x * y * Q ^ j) (m - j)
      = Q ^ m.choose 2 * x ^ m * poch Q y m
  | 0, x, y => by simp
  | m + 1, x, y => by
    have hA : ∑ j ∈ range (m + 1), (-1) ^ j * (Q ^ j * gaussBinom Q m j) * Q ^ (m + 1 - j).choose 2
          * poch Q x j * poch Q (x * y * Q ^ j) (m + 1 - j)
        = Q ^ m * (1 - x * y * Q ^ m) * (Q ^ m.choose 2 * x ^ m * poch Q y m) := by
      rw [← vandermonde Q m x y, mul_sum]
      refine sum_congr rfl fun j hj => ?_
      obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le (Nat.lt_succ_iff.1 (mem_range.1 hj))
      rw [show j + d + 1 - j = d + 1 by omega, show j + d - j = d by omega, poch_succ,
        choose_two_succ, pow_add, pow_add]
      ring
    have hB : ∑ i ∈ range (m + 1), (-1) ^ (i + 1) * gaussBinom Q m i * Q ^ (m + 1 - (i + 1)).choose 2
          * poch Q x (i + 1) * poch Q (x * y * Q ^ (i + 1)) (m + 1 - (i + 1))
        = -(1 - x) * (Q ^ m.choose 2 * (x * Q) ^ m * poch Q y m) := by
      rw [← vandermonde Q m (x * Q) y, mul_sum]
      refine sum_congr rfl fun i _ => ?_
      rw [show m + 1 - (i + 1) = m - i by omega, poch_succ',
        show x * y * Q ^ (i + 1) = x * Q * y * Q ^ i by ring]
      ring
    have hsplit : ∑ j ∈ range (m + 1 + 1), (-1) ^ j * gaussBinom Q (m + 1) j
          * Q ^ (m + 1 - j).choose 2 * poch Q x j * poch Q (x * y * Q ^ j) (m + 1 - j)
        = (∑ j ∈ range (m + 1), (-1) ^ j * (Q ^ j * gaussBinom Q m j) * Q ^ (m + 1 - j).choose 2
            * poch Q x j * poch Q (x * y * Q ^ j) (m + 1 - j))
          + ∑ i ∈ range (m + 1), (-1) ^ (i + 1) * gaussBinom Q m i
            * Q ^ (m + 1 - (i + 1)).choose 2 * poch Q x (i + 1)
            * poch Q (x * y * Q ^ (i + 1)) (m + 1 - (i + 1)) := by
      have h0 : ∑ j ∈ range (m + 1), (-1) ^ j * (Q ^ j * gaussBinom Q m j) * Q ^ (m + 1 - j).choose 2
            * poch Q x j * poch Q (x * y * Q ^ j) (m + 1 - j)
          = ∑ j ∈ range (m + 1 + 1), (-1) ^ j * (Q ^ j * gaussBinom Q m j)
            * Q ^ (m + 1 - j).choose 2 * poch Q x j * poch Q (x * y * Q ^ j) (m + 1 - j) := by
        rw [sum_range_succ _ (m + 1), gaussBinom_eq_zero_of_lt Q (Nat.lt_succ_self m)]
        simp
      rw [h0, sum_range_succ' _ (m + 1), sum_range_succ' _ (m + 1)]
      simp only [gaussBinom_zero, gaussBinom_succ_succ]
      rw [add_right_comm, ← sum_add_distrib]
      congr 1
      · exact sum_congr rfl fun i _ => by ring
      · ring
    rw [hsplit, hA, hB, poch_succ, choose_two_succ, pow_add, mul_pow]
    ring

/-- `[M; k+j] [k+j; k] = [M; k] [M-k; j]`, for `M = k + j + d`. -/
theorem gaussBinom_trinomial (q : R) (k j d : ℕ) :
    gaussBinom q (k + j + d) (k + j) * gaussBinom q (k + j) k
      = gaussBinom q (k + j + d) k * gaussBinom q (j + d) j := by
  let x : Polynomial ℤ := Polynomial.X
  have hP : ∀ n, P x 0 n ≠ 0 := fun n => by
    refine prod_ne_zero_iff.2 fun t _ h => ?_
    have := congrArg (Polynomial.eval 0) h
    simp [x] at this
  have key : gaussBinom x (k + j + d) (k + j) * gaussBinom x (k + j) k
      = gaussBinom x (k + j + d) k * gaussBinom x (j + d) j := by
    have h1 := gaussBinom_mul_P0 x (k + j) d
    have h2 := gaussBinom_mul_P0 x k j
    have h3 := gaussBinom_mul_P0 x k (j + d)
    have h4 := gaussBinom_mul_P0 x j d
    rw [← add_assoc] at h3
    refine mul_right_cancel₀ (mul_ne_zero (mul_ne_zero (hP k) (hP j)) (hP d)) ?_
    linear_combination h1 - h3 + gaussBinom x (k + j + d) (k + j) * P x 0 d * h2
      - gaussBinom x (k + j + d) k * P x 0 k * h4
  have := congrArg (Polynomial.eval₂RingHom (Int.castRingHom R) q) key
  simpa only [map_mul, map_gaussBinom', x, Polynomial.coe_eval₂RingHom, Polynomial.eval₂_X] using this

theorem choose_two_add (k m : ℕ) : (k + m).choose 2 = k.choose 2 + m.choose 2 + k * m := by
  induction m with
  | zero => simp
  | succ m ih => rw [← add_assoc, choose_two_succ, choose_two_succ, ih]; ring

/-- A sum over `k ≤ l ≤ M` in the other order, with `l = k + j`. -/
theorem sum_range_swap {S : Type*} [AddCommMonoid S] (M : ℕ) (f : ℕ → ℕ → S) :
    ∑ l ∈ range (M + 1), ∑ k ∈ range (l + 1), f l k
      = ∑ k ∈ range (M + 1), ∑ j ∈ range (M - k + 1), f (k + j) k := by
  rw [sum_sigma', sum_sigma']
  refine sum_nbij' (fun x => ⟨x.2, x.1 - x.2⟩) (fun x => ⟨x.1 + x.2, x.1⟩) ?_ ?_ ?_ ?_ ?_
  · rintro ⟨l, k⟩ h; simp only [mem_sigma, mem_range] at h ⊢; omega
  · rintro ⟨k, j⟩ h; simp only [mem_sigma, mem_range] at h ⊢; omega
  · rintro ⟨l, k⟩ h; simp only [mem_sigma, mem_range] at h
    simp only [Sigma.mk.injEq, heq_eq_eq, and_true]; omega
  · rintro ⟨k, j⟩ h; simp only [Sigma.mk.injEq, heq_eq_eq, true_and]; omega
  · rintro ⟨l, k⟩ h; simp only [mem_sigma, mem_range] at h
    simp only; rw [show k + (l - k) = l by omega]

/-- **Two expansions of a Rogers polynomial**, over any commutative ring. -/
theorem rogers_transform (Q β z : R) (M : ℕ) :
    Q ^ M.choose 2 * β ^ M * ∑ k ∈ range (M + 1), gaussBinom Q M k * poch Q β k * poch Q β (M - k) * z ^ k
      = ∑ l ∈ range (M + 1), (-1) ^ l * gaussBinom Q M l * Q ^ (M - l).choose 2 * poch Q β l
          * poch Q (β * z) l * poch Q (β * β * Q ^ l) (M - l) := by
  have hH : ∀ l, poch Q (β * z) l
      = ∑ k ∈ range (l + 1), (-1) ^ k * Q ^ k.choose 2 * gaussBinom Q l k * (β * z) ^ k := fun l => by
    have h := H_eq Q l (β * z) 1
    simp only [H, one_pow, mul_one] at h
    exact h.symm
  have hR : ∑ l ∈ range (M + 1), (-1) ^ l * gaussBinom Q M l * Q ^ (M - l).choose 2 * poch Q β l
          * poch Q (β * z) l * poch Q (β * β * Q ^ l) (M - l)
      = ∑ l ∈ range (M + 1), ∑ k ∈ range (l + 1), (-1) ^ l * gaussBinom Q M l
          * Q ^ (M - l).choose 2 * poch Q β l
          * ((-1) ^ k * Q ^ k.choose 2 * gaussBinom Q l k * (β * z) ^ k)
          * poch Q (β * β * Q ^ l) (M - l) :=
    sum_congr rfl fun l _ => by rw [hH, mul_sum, sum_mul]
  rw [hR, sum_range_swap, mul_sum]
  refine sum_congr rfl fun k hk => ?_
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le (Nat.lt_succ_iff.1 (mem_range.1 hk))
  rw [show k + m - k = m by omega]
  have hterm : ∀ j ∈ range (m + 1), (-1) ^ (k + j) * gaussBinom Q (k + m) (k + j)
          * Q ^ (k + m - (k + j)).choose 2 * poch Q β (k + j)
          * ((-1) ^ k * Q ^ k.choose 2 * gaussBinom Q (k + j) k * (β * z) ^ k)
          * poch Q (β * β * Q ^ (k + j)) (k + m - (k + j))
        = gaussBinom Q (k + m) k * poch Q β k * Q ^ k.choose 2 * (β * z) ^ k
          * ((-1) ^ j * gaussBinom Q m j * Q ^ (m - j).choose 2 * poch Q (β * Q ^ k) j
            * poch Q (β * Q ^ k * β * Q ^ j) (m - j)) := fun j hj => by
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le (Nat.lt_succ_iff.1 (mem_range.1 hj))
    have ht := gaussBinom_trinomial Q k j d
    rw [add_assoc] at ht
    have hs : (-1 : R) ^ k * (-1) ^ k = 1 := by rw [← mul_pow]; simp
    rw [show k + (j + d) - (k + j) = d by omega, show j + d - j = d by omega, poch_add, pow_add (-1),
      show β * β * Q ^ (k + j) = β * Q ^ k * β * Q ^ j by rw [pow_add]; ring]
    linear_combination ((-1) ^ k * (-1) ^ k * (-1) ^ j * Q ^ d.choose 2 * poch Q β k
        * poch Q (β * Q ^ k) j * Q ^ k.choose 2 * (β * z) ^ k * poch Q (β * Q ^ k * β * Q ^ j) d) * ht
      + (gaussBinom Q (k + (j + d)) k * gaussBinom Q (j + d) j * (-1) ^ j * Q ^ d.choose 2 * poch Q β k
        * poch Q (β * Q ^ k) j * Q ^ k.choose 2 * (β * z) ^ k * poch Q (β * Q ^ k * β * Q ^ j) d) * hs
  rw [sum_congr rfl hterm, ← mul_sum, vandermonde, choose_two_add, pow_add, pow_add, pow_add β,
    pow_mul Q]
  ring

end QCalculus.Rogers
