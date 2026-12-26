import MathlibExt.KashaevJones.RootOfUnity

/-!
# Sums of Gaussian binomials, and `q`-factorials at a root of unity

* `sBinom_sum`: the `q`-binomial theorem `∑_i [M choose i] ε^i s^{ai} = ∏_{t<M} (1 + ε s^{a+2t-M+1})`, over every ring.
* For `r` a root of `Φ_{4N}` and `N` invertible: `[x]! [N-1-x]! = [N-1]!` (`fact_refl`), all `[x]!`, `x < N`, are
  invertible, `[n+i choose n] = [N-1-n choose i]` (`sBinom_refl`), and `1/(q)_n`, `1/(q⁻¹)_n` in terms of `1/[n]!`.

-- Ref: [murakami-murakami2001] Lemma A.1, §4
-/

namespace MathlibExt.KashaevJones

open Polynomial Finset

variable {R : Type*} [CommRing R] (r : Rˣ)

/-- **The `q`-binomial theorem.** -/
theorem sBinom_sum (ε : R) (M : ℕ) : ∀ a : ℤ, ∑ i ∈ range (M + 1), sBinom r M i * ε ^ i * zp r (2 * a * i) =
    ∏ t ∈ range M, (1 + ε * zp r (2 * (a + 2 * t - M + 1))) := by
  induction M with
  | zero => intro a; simp [sBinom_zero, zp_zero]
  | succ M ih =>
    intro a
    rw [prod_range_succ', sum_range_succ']
    have h1 : ∏ t ∈ range M, (1 + ε * zp r (2 * (a + 2 * ((t + 1 : ℕ) : ℤ) - ((M + 1 : ℕ) : ℤ) + 1))) =
        ∏ t ∈ range M, (1 + ε * zp r (2 * ((a + 1) + 2 * t - M + 1))) := by
      refine prod_congr rfl fun t _ => ?_
      congr 3; push_cast; ring
    rw [h1, ← ih (a + 1), mul_add, mul_one]
    have h2 : ∀ i ∈ range (M + 1), sBinom r (M + 1) (i + 1) * ε ^ (i + 1) * zp r (2 * a * ((i + 1 : ℕ) : ℤ)) =
        sBinom r M (i + 1) * ε ^ (i + 1) * zp r (2 * (a + 1) * ((i + 1 : ℕ) : ℤ)) +
          sBinom r M i * ε ^ i * zp r (2 * (a + 1) * i) * (ε * zp r (2 * (a - M))) := by
      intro i hi
      rw [mem_range] at hi
      have h3 := pascal₁ r (by omega : i ≤ M) (2 * a * ((i + 1 : ℕ) : ℤ))
      rw [show 2 * a * ((i + 1 : ℕ) : ℤ) + 2 * (i + 1) = 2 * (a + 1) * ((i + 1 : ℕ) : ℤ) by push_cast; ring,
        show 2 * a * ((i + 1 : ℕ) : ℤ) - 2 * ((M : ℤ) - i) = 2 * (a + 1) * i + 2 * (a - M) by push_cast; ring,
        zp_add r (2 * (a + 1) * i)] at h3
      linear_combination ε ^ (i + 1) * h3
    rw [sum_congr rfl h2, sum_add_distrib, ← sum_mul]
    have h4 : ∑ i ∈ range (M + 1), sBinom r M i * ε ^ i * zp r (2 * (a + 1) * i) =
        ∑ i ∈ range (M + 1), sBinom r M (i + 1) * ε ^ (i + 1) * zp r (2 * (a + 1) * ((i + 1 : ℕ) : ℤ)) + 1 := by
      have h5 := sum_range_succ' (fun i : ℕ => sBinom r M i * ε ^ i * zp r (2 * (a + 1) * i)) (M + 1)
      rw [sum_range_succ, sBinom_eq_zero r (Nat.lt_succ_self M), zero_mul, zero_mul, add_zero] at h5
      rw [h5]; simp [sBinom_zero, zp_zero]
    rw [sBinom_zero, pow_zero, Nat.cast_zero, mul_zero, zp_zero, mul_one, mul_one, mul_zero, add_zero,
      show 2 * (a - ((M + 1 : ℕ) : ℤ) + 1) = 2 * (a - M) by push_cast; ring]
    linear_combination -h4

/-! ### At a root of `Φ_{4N}` -/

/-- `∏_{k≤n} (1 - q^k) = (-1)^n s^{n(n+1)/2} ∏_{k≤n} (s^k - s^{-k})`. -/
theorem poch_eq (n : ℕ) : ∏ k ∈ range n, (1 - zp r (4 * (k + 1))) = (-1) ^ n * zp r (n * (n + 1)) * sFact r n := by
  induction n with
  | zero => simp [zp_zero, sFact]
  | succ n ih =>
    rw [prod_range_succ, ih, sFact_succ]
    have h1 : zp r (((n + 1 : ℕ) : ℤ) * (((n + 1 : ℕ) : ℤ) + 1)) = zp r (n * (n + 1)) * zp r (2 * (n + 1)) := by
      rw [← zp_add]; congr 1; push_cast; ring
    have h2 : zp r (4 * ((n : ℤ) + 1)) = zp r (2 * (n + 1)) * zp r (2 * (n + 1)) := by rw [← zp_add]; congr 1; ring
    have h3 : zp r (2 * ((n : ℤ) + 1)) * zp r (-2 * (n + 1)) = 1 := by rw [← zp_add, ← zp_zero r]; congr 1; ring
    rw [h1, h2, pow_succ]
    linear_combination -(-1) ^ n * zp r (n * (n + 1)) * sFact r n * h3

theorem poch_inv_eq (n : ℕ) : ∏ k ∈ range n, (1 - zp r (-4 * (k + 1))) = zp r (-(n * (n + 1))) * sFact r n := by
  induction n with
  | zero => simp [zp_zero, sFact]
  | succ n ih =>
    rw [prod_range_succ, ih, sFact_succ]
    have h1 : zp r (-(((n + 1 : ℕ) : ℤ) * (((n + 1 : ℕ) : ℤ) + 1))) = zp r (-(n * (n + 1))) * zp r (-2 * (n + 1)) := by
      rw [← zp_add]; congr 1; push_cast; ring
    have h2 : zp r (-4 * ((n : ℤ) + 1)) = zp r (-2 * (n + 1)) * zp r (-2 * (n + 1)) := by rw [← zp_add]; congr 1; ring
    have h3 : zp r (2 * ((n : ℤ) + 1)) * zp r (-2 * (n + 1)) = 1 := by rw [← zp_add, ← zp_zero r]; congr 1; ring
    rw [h1, h2]
    linear_combination -zp r (-(n * (n + 1))) * sFact r n * h3

variable {r} {N : ℕ} [NeZero N] (hr : (cyclotomic (4 * N) R).IsRoot (r : R))

include hr in
/-- `s^{x+N} - s^{-(x+N)} = -(s^x - s^{-x})`. -/
theorem zp_half (x : ℤ) : zp r (x + 2 * N) = -zp r x := by rw [zp_add, half hr]; ring

include hr in
theorem fact_refl {x : ℕ} (hx : x ≤ N - 1) : sFact r x * sFact r (N - 1 - x) = sFact r (N - 1) := by
  have h : sFact r (N - 1) = ∏ k ∈ range (x + (N - 1 - x)), (zp r (2 * (k + 1)) - zp r (-2 * (k + 1))) := by
    rw [sFact, show x + (N - 1 - x) = N - 1 by omega]
  rw [h, prod_range_add, ← sFact]
  congr 1
  rw [← prod_range_reflect, sFact]
  refine prod_congr rfl fun j hj => ?_
  rw [mem_range] at hj
  have h1 : (((x + (N - 1 - x - 1 - j) : ℕ) : ℤ) + 1) = N - (j + 1) := by omega
  rw [h1, show 2 * ((N : ℤ) - (j + 1)) = -2 * (j + 1) + 2 * N by ring, zp_half hr,
    show zp r (2 * ((j : ℤ) + 1)) = zp r (-2 * ((N : ℤ) - (j + 1)) + 2 * N) by congr 1; ring, zp_half hr]
  ring

include hr in
theorem fact_top : (N : R) = (-1) ^ (N - 1) * zp r ((N - 1) * N) * sFact r (N - 1) := by
  rw [← prod_eq hr, poch_eq]
  congr 3
  have := NeZero.pos N
  rw [show ((N - 1 : ℕ) : ℤ) = N - 1 by omega]; ring

variable [Invertible (N : R)]

include hr in
theorem fact_unit {x : ℕ} (hx : x < N) : IsUnit (sFact r x) := by
  have h1 : IsUnit ((-1) ^ (N - 1) * zp r ((N - 1) * N) * sFact r (N - 1)) := fact_top hr ▸ isUnit_of_invertible (N : R)
  have h2 := isUnit_of_mul_isUnit_right h1
  rw [← fact_refl hr (by omega : x ≤ N - 1)] at h2
  exact isUnit_of_mul_isUnit_left h2

variable (r N) in
/-- `1/[n]!`, `[n]! = ∏_{k≤n} (s^k - s^{-k})`, for `n < N`: by `[n]! [N-1-n]! = [N-1]!` it is a multiple of `[N-1-n]!`. -/
def fI (n : ℕ) : R := ⅟(N : R) * (-1) ^ (N - 1) * zp r ((N - 1) * N) * sFact r (N - 1 - n)

include hr in
theorem fact_mul_fI {x : ℕ} (hx : x < N) : sFact r x * fI r N x = 1 := by
  have h1 := fact_refl hr (by omega : x ≤ N - 1)
  have h2 := fact_top hr
  have h3 : ⅟(N : R) * N = 1 := invOf_mul_self _
  rw [fI]
  linear_combination (⅟(N : R) * (-1) ^ (N - 1) * zp r ((N - 1) * N)) * h1 - ⅟(N : R) * h2 + h3

include hr in
/-- `[n+i choose n] = [N-1-n choose i]`. -/
theorem sBinom_refl {n i : ℕ} (h : n + i < N) : sBinom r (i + n) n = sBinom r (N - 1 - n) i := by
  have h1 := sBinom_fact r (by omega : n ≤ i + n)
  have h2 := sBinom_fact r (by omega : i ≤ N - 1 - n)
  have h3 := fact_refl hr (by omega : i + n ≤ N - 1)
  have h4 := fact_refl hr (by omega : n ≤ N - 1)
  rw [Nat.add_sub_cancel] at h1
  rw [show N - 1 - (i + n) = N - 1 - n - i by omega] at h3
  apply ((fact_unit hr (by omega : n < N)).mul (fact_unit hr (by omega : i < N))).mul_right_cancel
  apply (fact_unit hr (by omega : N - 1 - n - i < N)).mul_right_cancel
  linear_combination sFact r (N - 1 - n - i) * h1 + h3 - h4 - sFact r n * h2

omit [NeZero N] in
theorem sBinom_div {n k : ℕ} (h : k ≤ n) (h1 : sFact r k * fI r N k = 1) (h2 : sFact r (n - k) * fI r N (n - k) = 1)
    (h3 : sFact r n * fI r N n = 1) : fI r N k * fI r N (n - k) = fI r N n * sBinom r n k := by
  have h4 := sBinom_fact r h
  linear_combination (-fI r N k * fI r N (n - k)) * h3 + (fI r N n * fI r N k * fI r N (n - k)) * (-h4) +
    (fI r N n * sBinom r n k) * (sFact r (n - k) * fI r N (n - k) * h1 + h2)

theorem zp_pow4 (r : Rˣ) (k : ℤ) : zp (r ^ 4) k = zp r (4 * k) := by
  rw [zp, zp, zpow_mul]; norm_cast

theorem zp_pow4_inv (r : Rˣ) (k : ℤ) : zp ((r ^ 4)⁻¹) k = zp r (-4 * k) := by
  rw [zp, zp, zpow_mul, zpow_neg]; norm_cast

include hr in
theorem pochInv_eq {n : ℕ} (h : n < N) : pochInv (r ^ 4) N n = (-1) ^ n * zp r (-(n * (n + 1))) * fI r N n := by
  have h1 : pochInv (r ^ 4) N n * ((-1) ^ n * zp r (n * (n + 1)) * sFact r n) = 1 := by
    rw [← poch_eq, pochInv, mul_assoc, mul_comm (∏ k ∈ Ico _ _, _)]
    simp only [zp_pow4]
    rw [prod_range_mul_prod_Ico _ (by omega : n ≤ N - 1), prod_eq hr, invOf_mul_self]
  have h2 := fact_mul_fI hr h
  have h3 : zp r ((n : ℤ) * (n + 1)) * zp r (-(n * (n + 1))) = 1 := by rw [← zp_add, add_neg_cancel, zp_zero]
  have h4 : ((-1 : R) ^ n) * (-1) ^ n = 1 := by rw [← mul_pow]; simp
  linear_combination ((-1) ^ n * zp r (-(n * (n + 1))) * fI r N n) * h1 - pochInv (r ^ 4) N n *
    (h4 + (-1) ^ n * (-1) ^ n * h3 + (-1) ^ n * (-1) ^ n * zp r (n * (n + 1)) * zp r (-(n * (n + 1))) * h2)

include hr in
theorem pochInv_inv_eq {n : ℕ} (h : n < N) : pochInv ((r ^ 4)⁻¹) N n = zp r (n * (n + 1)) * fI r N n := by
  have h0 : ∏ k ∈ range (N - 1), (1 - zp r (-4 * (k + 1))) = N := by
    rw [← prod_eq hr, ← prod_range_reflect]
    refine prod_congr rfl fun k hk => ?_
    rw [mem_range] at hk
    rw [show (((N - 1 - 1 - k : ℕ) : ℤ) + 1) = N - (k + 1) by omega, ← zp_period hr (4 * ((k : ℤ) + 1)) (-1)]
    congr 2; ring
  have h1 : pochInv ((r ^ 4)⁻¹) N n * (zp r (-(n * (n + 1))) * sFact r n) = 1 := by
    rw [← poch_inv_eq, pochInv, mul_assoc, mul_comm (∏ k ∈ Ico _ _, _)]
    simp only [zp_pow4_inv]
    rw [prod_range_mul_prod_Ico _ (by omega : n ≤ N - 1), h0, invOf_mul_self]
  have h2 := fact_mul_fI hr h
  have h3 : zp r ((n : ℤ) * (n + 1)) * zp r (-(n * (n + 1))) = 1 := by rw [← zp_add, add_neg_cancel, zp_zero]
  linear_combination (zp r (n * (n + 1)) * fI r N n) * h1 - pochInv ((r ^ 4)⁻¹) N n *
    (h3 + zp r (n * (n + 1)) * zp r (-(n * (n + 1))) * h2)

end MathlibExt.KashaevJones
