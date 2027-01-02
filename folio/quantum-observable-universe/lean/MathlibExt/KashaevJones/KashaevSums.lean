import MathlibExt.KashaevJones.QBinomialSums
import MathlibExt.KashaevJones.JonesBraid

/-!
# The two sums behind Proposition 4.2 of Murakami–Murakami

Let `r` be a root of `Φ_{4N}`, `s = r²`, `q = r⁴`, `N` invertible. Write `b - c ≡ g + 1` modulo `N` with `0 ≤ g < N` and
`p = N - 1 - g`.

* `kashaev_sum`: `∑_{a,d} q^{-ka+dj} (R_K)^{cd}_{ab}` is a power of `r` times
  `∏_{t<g} (1 - q^{-(k+1+t)}) ∏_{t<p} (1 - q^{j+g+2+t})`. A nonzero entry has `a = c + v`, `d = b + w` with `v ≤ g`,
  `w ≤ p`, the double sum is a product of two sums, and each is an instance of the `q`-binomial theorem.
* `jones_sum`: the corresponding sum of entries of `R_J`, again by the `q`-binomial theorem, after
  `[i+n choose n] = [N-1-n choose i]`.
* `prod_match`, `prod_zero`: the two products agree, because the exponents agree modulo `N`; for `j < k` one factor of the
  first is `1 - q^N = 0`.

-- Ref: [murakami-murakami2001] Proposition 4.2
-/

namespace MathlibExt.KashaevJones

open Polynomial Finset

variable {R : Type*} [CommRing R] {r : Rˣ} {N : ℕ} [NeZero N]

omit [NeZero N] in
/-- A function with period `N` has the same sum over every `N` consecutive integers. -/
theorem sum_shift {f : ℤ → R} (hf : ∀ x, f (x + N) = f x) (c : ℤ) :
    ∑ v ∈ range N, f (c + v) = ∑ v ∈ range N, f v := by
  have h : ∀ c : ℤ, ∑ v ∈ range N, f (c + 1 + v) = ∑ v ∈ range N, f (c + v) := by
    intro c
    have h1 := sum_range_succ (fun v : ℕ => f (c + v)) N
    have h2 := sum_range_succ' (fun v : ℕ => f (c + v)) N
    rw [h1] at h2
    rw [hf, Nat.cast_zero, add_zero] at h2
    rw [add_right_cancel h2]
    exact sum_congr rfl fun v _ => by congr 1; push_cast; ring
  induction c using Int.induction_on with
  | zero => simp
  | succ c ih => rw [h, ih]
  | pred c ih => rw [← ih, ← h (-c - 1)]; simp

omit [NeZero N] in
theorem res_eq {x : ℤ} {y : ℕ} (z : ℤ) (hy : y < N) (h : x = y + N * z) : res N x = y := by
  rw [res, h, Int.add_mul_emod_self_left, Int.emod_eq_of_lt (by omega) (by omega), Int.toNat_natCast]

omit [NeZero N] in
theorem res_add (x y : ℤ) : res N (x + N * y) = res N x := by rw [res, Int.add_mul_emod_self_left]; rfl

variable (hr : (cyclotomic (4 * N) R).IsRoot (r : R)) [Invertible (N : R)]

include hr in
theorem coef_add_a (a b c d : ℤ) : kashaevCoef r N (a + N) b c d = kashaevCoef r N a b c d := by
  rw [kashaevCoef, kashaevCoef, show b - (a + N) - 1 = b - a - 1 + N * (-1) by ring,
    show a + N - c = a - c + N * 1 by ring, res_add, res_add, zp_pow4, zp_pow4,
    show 4 * (1 + c - b + (a + N - d) * (c - b)) = 4 * (1 + c - b + (a - d) * (c - b)) + 4 * N * (c - b) by ring,
    zp_period hr]

include hr in
theorem coef_add_d (a b c d : ℤ) : kashaevCoef r N a b c (d + N) = kashaevCoef r N a b c d := by
  rw [kashaevCoef, kashaevCoef, show c - (d + N) = c - d + N * (-1) by ring,
    show d + N - b = d - b + N * 1 by ring, res_add, res_add, zp_pow4, zp_pow4,
    show 4 * (1 + c - b + (a - (d + N)) * (c - b)) = 4 * (1 + c - b + (a - d) * (c - b)) + 4 * N * (-(c - b)) by ring,
    zp_period hr]

include hr in
/-- The entries of `R_K`, for `b = c + g + 1 + N z`, `a = c + v`, `d = c + g + 1 + w`. -/
theorem coef_eq (c z : ℤ) {g p v w : ℕ} (hN : g + p + 1 = N) (hv : v < N) (hw : w < N) :
    kashaevCoef r N (c + v) (c + g + 1 + N * z) c (c + g + 1 + w) =
      if v ≤ g ∧ w ≤ p then
        N * zp r (4 * (-g + (g + 1) * (g + 1 + w - v))) *
          (((-1) ^ (g - v) * zp r (-((g - v : ℕ) * ((g - v : ℕ) + 1))) * fI r N (g - v)) * (zp r (v * (v + 1)) * fI r N v) *
            ((-1) ^ (p - w) * zp r (-((p - w : ℕ) * ((p - w : ℕ) + 1))) * fI r N (p - w)) * (zp r (w * (w + 1)) * fI r N w))
      else 0 := by
  have h2 : res N (c + v - c) = v := res_eq 0 hv (by ring)
  have h4 : res N (c + g + 1 + w - (c + g + 1 + N * z)) = w := res_eq (-z) hw (by ring)
  rw [kashaevCoef, h2, h4]
  by_cases h : v ≤ g ∧ w ≤ p
  · have h1 : res N (c + g + 1 + N * z - (c + v) - 1) = g - v := res_eq z (by omega) (by push_cast [h.1]; ring)
    have h3 : res N (c - (c + g + 1 + w)) = p - w :=
      res_eq (-1) (by omega) (by push_cast [h.2]; rw [← hN]; push_cast; ring)
    rw [h1, h3, if_pos ⟨by omega, by omega⟩, if_pos h, pochInv_eq hr (by omega), pochInv_eq hr (by omega),
      pochInv_inv_eq hr hv, pochInv_inv_eq hr hw, zp_pow4,
      show 4 * (1 + c - (c + g + 1 + N * z) + (c + v - (c + g + 1 + w)) * (c - (c + g + 1 + N * z))) =
        4 * (-g + (g + 1) * (g + 1 + w - v)) + 4 * N * (-z - (v - g - 1 - w) * z) by ring, zp_period hr]
  · rw [if_neg h, if_neg]
    rintro ⟨h5, h6⟩
    by_cases hg : v ≤ g
    · have h1 : res N (c + g + 1 + N * z - (c + v) - 1) = g - v := res_eq z (by omega) (by push_cast [hg]; ring)
      have h3 : res N (c - (c + g + 1 + w)) = N + p - w :=
        res_eq (-2) (by omega) (by rw [Nat.cast_sub (by omega)]; rw [← hN]; push_cast; ring)
      omega
    · have h1 : res N (c + g + 1 + N * z - (c + v) - 1) = N + g - v :=
        res_eq (z - 1) (by omega) (by rw [Nat.cast_sub (by omega)]; push_cast; ring)
      have h3 : res N (c - (c + g + 1 + w)) = p - w :=
        res_eq (-1) (by omega) (by rw [Nat.cast_sub (by omega)]; rw [← hN]; push_cast; ring)
      omega

omit [NeZero N] [Invertible (N : R)] in
/-- A sum over `v < N` of terms that vanish for `v > g`. -/
theorem sum_cut {g : ℕ} (hg : g < N) (f : ℕ → R) :
    ∑ v ∈ range N, (if v ≤ g then f v else 0) = ∑ v ∈ range (g + 1), f v := by
  rw [← sum_filter]
  refine sum_congr ?_ fun _ _ => rfl
  ext v; simp only [mem_filter, mem_range]; omega

include hr in
/-- **The sum of entries of `R_K`.** -/
theorem kashaev_sum (c z k j : ℤ) {g p : ℕ} (hN : g + p + 1 = N) :
    ∑ a ∈ range N, ∑ d ∈ range N, zp r (-4 * k * a + 4 * d * j) * kashaevCoef r N a (c + g + 1 + N * z) c d =
      zp r (-4 * k * c + 4 * (c + g + 1) * j + 4 * (-g + (g + 1) * (g + 1)) - g * (g + 1) - p * (p + 1) + N * (N - 1)) *
        ((∏ t ∈ range g, (1 - zp r (-4 * (k + 1 + t)))) * ∏ t ∈ range p, (1 - zp r (4 * (j + g + 2 + t)))) := by
  have e1 : ∑ a ∈ range N, ∑ d ∈ range N, zp r (-4 * k * a + 4 * d * j) * kashaevCoef r N a (c + g + 1 + N * z) c d =
      ∑ v ∈ range N, ∑ w ∈ range N, zp r (-4 * k * (c + v) + 4 * (c + g + 1 + w) * j) *
        kashaevCoef r N (c + v) (c + g + 1 + N * z) c (c + g + 1 + w) := by
    rw [← sum_shift (N := N) (f := fun a : ℤ => ∑ d ∈ range N, zp r (-4 * k * a + 4 * d * j) *
      kashaevCoef r N a (c + g + 1 + N * z) c d) ?_ c]
    · refine sum_congr rfl fun v _ => ?_
      rw [← sum_shift (N := N) (f := fun d : ℤ => zp r (-4 * k * (c + v) + 4 * d * j) *
        kashaevCoef r N (c + v) (c + g + 1 + N * z) c d) ?_ (c + g + 1)]
      intro d
      try dsimp only
      rw [coef_add_d hr, show -4 * k * (c + v) + 4 * (d + N) * j = -4 * k * (c + v) + 4 * d * j + 4 * N * j by ring,
        zp_period hr]
    · intro a
      refine sum_congr rfl fun d _ => ?_
      rw [coef_add_a hr, show -4 * k * (a + N) + 4 * d * j = -4 * k * a + 4 * d * j + 4 * N * (-k) by ring, zp_period hr]
  have hg := fact_mul_fI hr (by omega : g < N)
  have hp := fact_mul_fI hr (by omega : p < N)
  have e2 : ∀ v ∈ range N, ∀ w ∈ range N, zp r (-4 * k * (c + v) + 4 * (c + g + 1 + w) * j) *
        kashaevCoef r N (c + v) (c + g + 1 + N * z) c (c + g + 1 + w) =
      N * (-1) ^ (g + p) * fI r N g * fI r N p * zp r (-4 * k * c + 4 * (c + g + 1) * j +
        4 * (-g + (g + 1) * (g + 1)) - g * (g + 1) - p * (p + 1)) *
      ((if v ≤ g then sBinom r g v * (-1) ^ v * zp r (2 * (-2 * k - g - 1) * v) else 0) *
        (if w ≤ p then sBinom r p w * (-1) ^ w * zp r (2 * (p + 1 + 2 * j + 2 * (g + 1)) * w) else 0)) := by
    intro v hv w hw
    rw [mem_range] at hv hw
    rw [coef_eq hr c z hN hv hw]
    by_cases h1 : v ≤ g
    swap
    · rw [if_neg (fun h => h1 h.1), if_neg h1]; ring
    by_cases h2 : w ≤ p
    swap
    · rw [if_neg (fun h => h2 h.2), if_neg h2]; ring
    rw [if_pos ⟨h1, h2⟩, if_pos h1, if_pos h2]
    have h3 := sBinom_div h1 (fact_mul_fI hr hv) (fact_mul_fI hr (by omega : g - v < N)) hg
    have h4 := sBinom_div h2 (fact_mul_fI hr hw) (fact_mul_fI hr (by omega : p - w < N)) hp
    have h5 : ((-1 : R)) ^ (g - v) * (-1) ^ (p - w) = (-1) ^ (g + p) * (-1) ^ v * (-1) ^ w := by
      rw [← pow_add, ← pow_add, ← pow_add]
      exact neg_one_pow_congr (by constructor <;> intro h <;> rw [Nat.even_iff] at * <;> omega)
    have h6 : zp r (-4 * k * (c + v) + 4 * (c + g + 1 + w) * j) * (zp r (4 * (-g + (g + 1) * (g + 1 + w - v))) *
          (zp r (-((g - v : ℕ) * ((g - v : ℕ) + 1))) * zp r (v * (v + 1)) *
            zp r (-((p - w : ℕ) * ((p - w : ℕ) + 1))) * zp r (w * (w + 1)))) =
        zp r (-4 * k * c + 4 * (c + g + 1) * j + 4 * (-g + (g + 1) * (g + 1)) - g * (g + 1) - p * (p + 1)) *
          (zp r (2 * (-2 * k - g - 1) * v) * zp r (2 * (p + 1 + 2 * j + 2 * (g + 1)) * w)) := by
      simp only [← zp_add]
      congr 1; push_cast [h1, h2]; ring
    calc _ = (N : R) * ((-1) ^ (g - v) * (-1) ^ (p - w)) * (fI r N v * fI r N (g - v)) * (fI r N w * fI r N (p - w)) *
          (zp r (-4 * k * (c + v) + 4 * (c + g + 1 + w) * j) * (zp r (4 * (-g + (g + 1) * (g + 1 + w - v))) *
          (zp r (-((g - v : ℕ) * ((g - v : ℕ) + 1))) * zp r (v * (v + 1)) *
            zp r (-((p - w : ℕ) * ((p - w : ℕ) + 1))) * zp r (w * (w + 1))))) := by ring
      _ = _ := by rw [h3, h4, h5, h6]; ring
  rw [e1, sum_congr rfl fun v hv => sum_congr rfl fun w hw => e2 v hv w hw]
  simp only [← mul_sum, ← sum_mul]
  rw [sum_cut (by omega : g < N), sum_cut (by omega : p < N), sBinom_sum, sBinom_sum]
  have e3 : ∏ t ∈ range g, (1 + -1 * zp r (2 * (-2 * k - g - 1 + 2 * t - g + 1))) =
      ∏ t ∈ range g, (1 - zp r (-4 * (k + 1 + t))) := by
    rw [← prod_range_reflect]
    refine prod_congr rfl fun t ht => ?_
    rw [mem_range] at ht
    rw [show ((g - 1 - t : ℕ) : ℤ) = g - 1 - t by omega, neg_one_mul, ← sub_eq_add_neg]
    congr 2; ring
  have e4 : ∏ t ∈ range p, (1 + -1 * zp r (2 * (p + 1 + 2 * j + 2 * (g + 1) + 2 * t - p + 1))) =
      ∏ t ∈ range p, (1 - zp r (4 * (j + g + 2 + t))) := by
    refine prod_congr rfl fun t _ => ?_
    rw [neg_one_mul, ← sub_eq_add_neg]; congr 2; ring
  have e5 : (N : R) * (-1) ^ (g + p) * fI r N g * fI r N p = zp r (N * (N - 1)) := by
    have h1 := fact_top hr
    have h2 := fact_refl hr (by omega : g ≤ N - 1)
    rw [show N - 1 - g = p by omega] at h2
    have h4 : ((-1 : R) ^ (g + p)) * (-1) ^ (g + p) = 1 := by rw [← mul_pow]; simp
    rw [show N - 1 = g + p by omega] at h1 h2
    rw [show (N : ℤ) * (N - 1) = (N - 1) * N by ring]
    conv_lhs => rw [h1, ← h2]
    linear_combination (zp r ((N - 1) * N) * sFact r g * sFact r p * fI r N g * fI r N p) * h4 +
      (zp r ((N - 1) * N) * sFact r p * fI r N p) * hg + zp r ((N - 1) * N) * hp
  rw [e3, e4, e5, ← zp_add]
  congr 2; ring

include hr in
/-- **The sum of entries of `R_J`.** -/
theorem jones_sum (b c : ℤ) {k n : ℕ} (hk : k + n < N) :
    ∑ i ∈ range (N - n), zp r (4 * b * (i + n) - 4 * c * i + 2 * (N - 1) * (i - k)) * jc r N k (i + n) n =
      zp r (4 * b * n - 2 * (N - 1) * k + (2 * n - N + 1) * wx N k + n * (2 * n - N + 1 - wx N k) - n * n - n) *
        wp r N k n * ∏ t ∈ range (N - 1 - n), (1 - zp r (4 * (b - c + k + n + 1 + t))) := by
  have h1 : ∀ i ∈ range (N - n),
      zp r (4 * b * (i + n) - 4 * c * i + 2 * (N - 1) * (i - k)) * jc r N k (i + n) n =
        zp r (4 * b * n - 2 * (N - 1) * k + (2 * n - N + 1) * wx N k + n * (2 * n - N + 1 - wx N k) - n * n - n) *
          wp r N k n * (sBinom r (N - 1 - n) i * 1 ^ i * zp r (2 * (2 * (b - c) + 2 * k + n) * i)) := by
    intro i hi
    rw [mem_range] at hi
    rw [jc, sBinom_refl hr (by omega), one_pow, mul_one]
    have h2 : zp r (4 * b * (i + n) - 4 * c * i + 2 * (N - 1) * (i - k)) *
        zp r (wx N (i + n) * wx N k + n * (wx N (i + n) - wx N k) - n * n - n) =
        zp r (4 * b * n - 2 * (N - 1) * k + (2 * n - N + 1) * wx N k + n * (2 * n - N + 1 - wx N k) - n * n - n) *
          zp r (2 * (2 * (b - c) + 2 * k + n) * i) := by
      rw [← zp_add, ← zp_add]; congr 1; simp only [wx]; push_cast; ring
    linear_combination (sBinom r (N - 1 - n) i * wp r N k n) * h2
  rw [sum_congr rfl h1, ← mul_sum, show N - n = N - 1 - n + 1 by omega, sBinom_sum]
  congr 1
  refine prod_congr rfl fun t _ => ?_
  have h : zp r (2 * (2 * (b - c) + 2 * k + n + 2 * t - (N - 1 - n : ℕ) + 1)) =
      -zp r (4 * (b - c + k + n + 1 + t)) := by
    rw [← zp_half hr, ← zp_period hr (2 * _) 1, show ((N - 1 - n : ℕ) : ℤ) = N - 1 - n by omega]
    congr 1; ring
  rw [one_mul, h, ← sub_eq_add_neg]

omit [Invertible (N : R)] in
include hr in
/-- `∏_{t<n} (s^{N-1-k-t} - s^{-(N-1-k-t)})` in terms of `1 - q^x`. -/
theorem wp_eq (k n : ℕ) : wp r N k n =
    zp r (2 * N * n - 2 * n * (k + 1) - n * (n - 1)) * ∏ t ∈ range n, (1 - zp r (4 * (k + 1 + t))) := by
  induction n with
  | zero => simp [wp, zp_zero]
  | succ n ih =>
    rw [wp_succ, ih, prod_range_succ]
    have h1 : wn r N (k + n) = zp r (2 * N - 2 * (k + 1 + n)) * (1 - zp r (4 * (k + 1 + n))) := by
      rw [mul_sub, mul_one, ← zp_add, wn, ← zp_period hr (-2 * ((N : ℤ) - 1 - (k + n : ℕ))) 1]
      congr 2 <;> push_cast <;> ring
    have h2 : zp r (2 * N * ((n + 1 : ℕ) : ℤ) - 2 * ((n + 1 : ℕ) : ℤ) * (k + 1) - ((n + 1 : ℕ) : ℤ) * (((n + 1 : ℕ) : ℤ) - 1)) =
        zp r (2 * N * n - 2 * n * (k + 1) - n * (n - 1)) * zp r (2 * N - 2 * (k + 1 + n)) := by
      rw [← zp_add]; congr 1; push_cast; ring
    rw [h1, h2]; ring

omit [Invertible (N : R)] in
include hr in
theorem prod_neg_eq (k g : ℕ) : ∏ t ∈ range g, (1 - zp r (-4 * (k + 1 + t))) =
    zp r (2 * N * g - 4 * g * (k + 1) - 2 * g * (g - 1)) * ∏ t ∈ range g, (1 - zp r (4 * (k + 1 + t))) := by
  induction g with
  | zero => simp [zp_zero]
  | succ g ih =>
    rw [prod_range_succ, ih, prod_range_succ]
    have h1 : (1 - zp r (-4 * (k + 1 + g))) = zp r (2 * N - 4 * (k + 1 + g)) * (1 - zp r (4 * (k + 1 + g))) := by
      have h : zp r (-4 * ((k : ℤ) + 1 + g)) * zp r (4 * (k + 1 + g)) = 1 := by
        rw [← zp_add, ← zp_zero r]; congr 1; ring
      rw [show 2 * (N : ℤ) - 4 * (k + 1 + g) = -4 * (k + 1 + g) + 2 * N by ring, zp_half hr]
      linear_combination -h
    have h2 : zp r (2 * N * ((g + 1 : ℕ) : ℤ) - 4 * ((g + 1 : ℕ) : ℤ) * (k + 1) -
        2 * ((g + 1 : ℕ) : ℤ) * (((g + 1 : ℕ) : ℤ) - 1)) =
        zp r (2 * N * g - 4 * g * (k + 1) - 2 * g * (g - 1)) * zp r (2 * N - 4 * (k + 1 + g)) := by
      rw [← zp_add]; congr 1; push_cast; ring
    rw [h1, h2]; ring

omit [NeZero N] [Invertible (N : R)] in
/-- Exchanging the ends of two overlapping intervals. -/
theorem prod_exchange (f : ℕ → R) {a b c d : ℕ} (h1 : a ≤ b) (h2 : c ≤ d) (h3 : a ≤ d) (h4 : c ≤ b) :
    (∏ x ∈ Ico a b, f x) * ∏ x ∈ Ico c d, f x = (∏ x ∈ Ico a d, f x) * ∏ x ∈ Ico c b, f x := by
  rw [← prod_Ico_consecutive f (le_max_left a c) (max_le h1 h4), ← prod_Ico_consecutive f (le_max_right a c) (max_le h3 h2),
    ← prod_Ico_consecutive f (le_max_left a c) (max_le h3 h2), ← prod_Ico_consecutive f (le_max_right a c) (max_le h1 h4)]
  ring

omit [Invertible (N : R)] in
include hr in
/-- The two products agree: `[k+1, k+g] ∪ [j+g+2, j+N]` and `[k+1, j] ∪ [j+g+2, k+g+N]` agree modulo `N`, `j = k + n`. -/
theorem prod_match {k n g p : ℕ} (hN : g + p + 1 = N) (hk : k + n < N) :
    (∏ t ∈ range g, (1 - zp r (4 * (k + 1 + t)))) * ∏ t ∈ range p, (1 - zp r (4 * ((k + n : ℕ) + g + 2 + t))) =
      (∏ t ∈ range n, (1 - zp r (4 * (k + 1 + t)))) *
        ∏ t ∈ range (N - 1 - n), (1 - zp r (4 * ((g : ℤ) + 1 + k + n + 1 + t))) := by
  have h1 : ∀ m : ℕ, ∏ t ∈ range m, (1 - zp r (4 * (k + 1 + t))) =
      ∏ x ∈ Ico (k + N + 1) (k + N + 1 + m), (1 - zp r (4 * (x : ℤ))) := by
    intro m
    rw [prod_Ico_eq_prod_range, Nat.add_sub_cancel_left]
    refine prod_congr rfl fun t _ => ?_
    rw [← zp_period hr (4 * ((k : ℤ) + 1 + t)) 1]
    congr 2; push_cast; ring
  have h2 : ∀ m : ℕ, ∏ t ∈ range m, (1 - zp r (4 * ((g : ℤ) + 1 + k + n + 1 + t))) =
      ∏ x ∈ Ico (k + n + g + 2) (k + n + g + 2 + m), (1 - zp r (4 * (x : ℤ))) := by
    intro m
    rw [prod_Ico_eq_prod_range, Nat.add_sub_cancel_left]
    refine prod_congr rfl fun t _ => ?_
    congr 2; push_cast; ring
  have h3 : ∏ t ∈ range p, (1 - zp r (4 * (((k + n : ℕ) : ℤ) + g + 2 + t))) =
      ∏ t ∈ range p, (1 - zp r (4 * ((g : ℤ) + 1 + k + n + 1 + t))) :=
    prod_congr rfl fun t _ => by congr 2; push_cast; ring
  rw [h3, h1, h1, h2, h2, prod_exchange _ (by omega) (by omega) (by omega) (by omega)]
  congr 2 <;> congr 1 <;> omega

omit [Invertible (N : R)] in
include hr in
/-- For `j < k` one factor is `1 - q^N = 0`. -/
theorem prod_zero {k j g p : ℕ} (hN : g + p + 1 = N) (hk : k < N) (hj : j < k) :
    (∏ t ∈ range g, (1 - zp r (4 * (k + 1 + t)))) * ∏ t ∈ range p, (1 - zp r (4 * ((j : ℤ) + g + 2 + t))) = 0 := by
  by_cases h : N ≤ k + g
  · rw [prod_eq_zero (i := N - k - 1) (mem_range.mpr (by omega)), zero_mul]
    rw [show (k : ℤ) + 1 + (N - k - 1 : ℕ) = N by omega, full hr, sub_self]
  · rw [mul_comm, prod_eq_zero (i := N - (j + g + 2)) (mem_range.mpr (by omega)), zero_mul]
    rw [show (j : ℤ) + g + 2 + (N - (j + g + 2) : ℕ) = N by omega, full hr, sub_self]

include hr in
/-- **The entries of the two mixed transforms agree**, `b - c = g + 1 + N z`. -/
theorem mixed_entry (c z : ℤ) {g p k j : ℕ} (hN : g + p + 1 = N) (hk : k < N) (hj : j < N) :
    ∑ a ∈ range N, ∑ d ∈ range N, zp r (-4 * k * a + 4 * d * j) * kashaevCoef r N a (c + g + 1 + N * z) c d =
      zp r (-((N + 1) * (N - 3))) * if k ≤ j then
        ∑ i ∈ range (N - (j - k)), zp r (4 * (c + g + 1 + N * z) * (i + (j - k : ℕ)) - 4 * c * i + 2 * (N - 1) * (i - k)) *
          jc r N k (i + (j - k)) (j - k) else 0 := by
  rw [kashaev_sum hr c z k j hN, prod_neg_eq hr]
  split_ifs with h
  swap
  · have h1 := prod_zero hr hN hk (by omega : j < k)
    rw [mul_zero, mul_assoc (zp r _) (∏ t ∈ range g, _), h1, mul_zero, mul_zero]
  obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le h
  rw [Nat.add_sub_cancel_left, jones_sum hr _ _ hj, wp_eq hr]
  have h1 : ∏ t ∈ range (N - 1 - n), (1 - zp r (4 * (c + g + 1 + N * z - c + k + n + 1 + t))) =
      ∏ t ∈ range (N - 1 - n), (1 - zp r (4 * ((g : ℤ) + 1 + k + n + 1 + t))) := by
    refine prod_congr rfl fun t _ => ?_
    rw [← zp_period hr (4 * ((g : ℤ) + 1 + k + n + 1 + t)) z]; congr 2; ring
  rw [h1]
  have h2 : zp r (-4 * k * c + 4 * (c + g + 1) * (k + n : ℕ) + 4 * (-g + (g + 1) * (g + 1)) - g * (g + 1) - p * (p + 1) +
        N * (N - 1)) * zp r (2 * N * g - 4 * g * (k + 1) - 2 * g * (g - 1)) =
      zp r (-((N + 1) * (N - 3))) * zp r (4 * (c + g + 1 + N * z) * n - 2 * (N - 1) * k + (2 * n - N + 1) * wx N k +
        n * (2 * n - N + 1 - wx N k) - n * n - n) * zp r (2 * N * n - 2 * n * (k + 1) - n * (n - 1)) := by
    simp only [← zp_add]
    rw [← zp_period hr (-((N + 1) * (N - 3)) + _ + _) (g + k - n * z)]
    congr 1
    have h2 : (p : ℤ) = N - 1 - g := by omega
    rw [h2]; simp only [wx]; push_cast; ring
  have h3 := prod_match hr hN hj
  generalize (∏ t ∈ range g, (1 - zp r (4 * ((k : ℤ) + 1 + t)))) = P₁ at h3 ⊢
  generalize (∏ t ∈ range p, (1 - zp r (4 * (((k + n : ℕ) : ℤ) + g + 2 + t)))) = P₂ at h3 ⊢
  generalize (∏ t ∈ range n, (1 - zp r (4 * ((k : ℤ) + 1 + t)))) = P₃ at h3 ⊢
  generalize (∏ t ∈ range (N - 1 - n), (1 - zp r (4 * ((g : ℤ) + 1 + k + n + 1 + t)))) = P₄ at h3 ⊢
  rw [show ∀ x y : R, x * (y * P₁ * P₂) = x * y * (P₁ * P₂) from fun x y => by ring, h2, h3]
  ring

end MathlibExt.KashaevJones
