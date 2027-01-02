import QOU.Core.QStepIdentities

/-!
# The Temperley–Lieb Bratteli walk over a commutative ring

The weights of the walk are `p_up(n) = B(n+2) / ([2] B(n+1))` and `p_down(n) = B(n) / ([2] B(n+1))` for the
balanced `q`-integers `B`. Here the denominators are units of a commutative ring and no field is needed.

* `up_add_down`: the two weights add up to `1`.
* `bal_succ`: `B(n+1) = q B(n) + q⁻ⁿ`, from which both bounds follow.
* `down_bounds`: over an ordered commutative ring and for `q > 1`,
  `0 ≤ 1/(1+q²) - p_down(n) ≤ q⁻²ⁿ` and `1/[2]² ≤ p_down(n+1)`.
-/

set_option autoImplicit false

namespace QOU.Core.QStepIdentities

section Ring

variable {R : Type*} [CommRing R]

/-- Where `[2] B(n+1)` has the inverse `w`, the up and the down weight add up to `1`. -/
theorem up_add_down (t w : R) (n : ℕ) (hw : t * bal t (n + 1) * w = 1) :
    bal t (n + 2) * w + bal t n * w = 1 := by
  rw [← add_mul, walk_sum, hw]

/-- `B(n+1) = q B(n) + q⁻ⁿ`. -/
theorem bal_succ {x xi : R} (hx : x * xi = 1) (n : ℕ) :
    bal (x + xi) (n + 1) = x * bal (x + xi) n + xi ^ n := by
  induction n with
  | zero => simp [bal]
  | succ n ih =>
    have h : bal (x + xi) (n + 2) = (x + xi) * bal (x + xi) (n + 1) - bal (x + xi) n := by simp only [bal]
    rw [h]
    linear_combination xi * ih + bal (x + xi) n * hx

end Ring

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- For `q > 1` with inverse `q'`: `qⁿ ≤ B(n+1)`. -/
theorem pow_le_bal_succ {q q' : R} (hq : 1 < q) (hqq : q * q' = 1) (n : ℕ) : q ^ n ≤ bal (q + q') (n + 1) := by
  have h0 : 0 < q := zero_lt_one.trans hq
  have h0' : 0 < q' := pos_of_mul_pos_right (by rw [hqq]; exact zero_lt_one) h0.le
  induction n with
  | zero => simp [bal]
  | succ n ih =>
    rw [bal_succ hqq (n + 1), pow_succ']
    have := mul_le_mul_of_nonneg_left ih h0.le
    have := pow_pos h0' (n + 1)
    linarith

/-- **The two bounds on the down weight.** Let `q > 1` have the inverse `q'`, let `v` be the inverse of
`1 + q²`, `s` the inverse of `[2]`, and let `w` be the inverse of `[2] B(n+1)`. Then
`0 ≤ v - B(n) w ≤ q'²ⁿ`, and `s² ≤ B(n) w` for `n ≥ 1`. -/
theorem down_bounds {q q' v s w : R} (hq : 1 < q) (hqq : q * q' = 1) (hv : (1 + q ^ 2) * v = 1)
    (hs : (q + q') * s = 1) (n : ℕ) (hw : (q + q') * bal (q + q') (n + 1) * w = 1) :
    (0 ≤ v - bal (q + q') n * w ∧ v - bal (q + q') n * w ≤ q' ^ (2 * n)) ∧
      (1 ≤ n → s ^ 2 ≤ bal (q + q') n * w) := by
  have h0 : 0 < q := zero_lt_one.trans hq
  have h0' : 0 < q' := pos_of_mul_pos_right (by rw [hqq]; exact zero_lt_one) h0.le
  have hT : 0 < q + q' := add_pos h0 h0'
  have hB : 0 < bal (q + q') (n + 1) := (pow_pos h0 n).trans_le (pow_le_bal_succ hq hqq n)
  have hD := mul_pos hT hB
  have hw0 : 0 < w := pos_of_mul_pos_right (by rw [hw]; exact zero_lt_one) hD.le
  have h1 : 0 < 1 + q ^ 2 := by positivity
  have hv0 : 0 < v := pos_of_mul_pos_right (by rw [hv]; exact zero_lt_one) h1.le
  have hp := pow_pos h0' n
  -- the difference is `[2] q'ⁿ` divided by the two denominators
  have key : v - bal (q + q') n * w = (q + q') * q' ^ n * (v * w) := by
    have e := bal_succ hqq n
    linear_combination (-v) * hw + (bal (q + q') n * w) * hv + (q + q') * v * w * e
      + (bal (q + q') n * v * w) * hqq
  refine ⟨⟨key ▸ (by positivity), ?_⟩, fun hn => ?_⟩
  · have h2 : 1 ≤ (1 + q ^ 2) * (bal (q + q') (n + 1) * q' ^ n) := by
      have e : 1 ≤ bal (q + q') (n + 1) * q' ^ n := by
        have := mul_le_mul_of_nonneg_right (pow_le_bal_succ hq hqq n) hp.le
        rwa [← mul_pow, hqq, one_pow] at this
      nlinarith [sq_nonneg q]
    have h3 := mul_le_mul_of_nonneg_left h2 (by positivity : 0 ≤ (q + q') * q' ^ n * (v * w))
    rw [key]
    calc (q + q') * q' ^ n * (v * w) = (q + q') * q' ^ n * (v * w) * 1 := (mul_one _).symm
      _ ≤ _ := h3
      _ = q' ^ (2 * n) := by
        rw [two_mul, pow_add]
        linear_combination (q' ^ n * q' ^ n * ((q + q') * bal (q + q') (n + 1) * w)) * hv
          + (q' ^ n * q' ^ n) * hw
  · obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
    have hs0 : 0 < s := pos_of_mul_pos_right (by rw [hs]; exact zero_lt_one) hT.le
    have hm : 0 ≤ bal (q + q') m := by
      rcases m with _ | m
      · simp [bal]
      · exact ((pow_pos h0 m).trans_le (pow_le_bal_succ hq hqq m)).le
    have e := walk_sum (q + q') m
    have : bal (q + q') (m + 1) * w - s ^ 2 = bal (q + q') m * (s * w) := by
      have e' : bal (q + q') (m + 1 + 1) = (q + q') * bal (q + q') (m + 1) - bal (q + q') m := by
        linear_combination e
      rw [e'] at hw
      linear_combination s ^ 2 * hw
        - (w * bal (q + q') (m + 1) * ((q + q') * s + 1) - s * w * bal (q + q') m) * hs
    linarith [mul_nonneg hm (mul_pos hs0 hw0).le]

end Ordered

end QOU.Core.QStepIdentities
