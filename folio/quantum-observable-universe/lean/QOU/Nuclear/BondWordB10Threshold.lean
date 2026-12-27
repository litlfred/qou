import QOU.Nuclear.BondWordB10Characters

/-!
# Where the bond word `B10` passes and fails: exact thresholds

Bean `qou-prsx`. For `q ≥ 1`, in any strictly ordered commutative ring:

| Character | Word | Non-negative exactly when | Root between |
|---|---|---|---|
| `(3,3)` on six strands | `B10` | `r ≤ q`, `p33 (r²) = 0` | 1.107134 and 1.107135 |
| `(3,2)` on five strands | `B10` | `r ≤ q`, `p32 (r²) = 0` | 1.106279 and 1.106280 |
| `(3,2)` on five strands | reverse | `r ≤ q`, `r32 (r²) = 0`, for `q ≤ 3/2` | 1.104127 and 1.104128 |
| `(5)` on five strands | both | `q ≤ r`, `s5 (r²) = 0` | 1.587885 and 1.587886 |

`p33`, `p32`, `r32`, `s5` are the explicit integer polynomials of `BondWordB10Characters`. The
theorems say that `r` is the only root in the stated range, so each threshold is one algebraic
number. `r32` has a second root above `3/2`, so its threshold is not its largest root.

**What this gives.** Reading 3 asks that all characters be non-negative. So `B10` can pass only for
`r ≤ q ≤ r'` (`b10_window`): there is an upper end as well as a lower one. The reverse word likewise
fails below its `r` and above `r'` (`b10rev_window`). These are necessary conditions. That the
other characters are non-negative inside the window is not proved here.

`b10_fails` and `b10rev_fails` say the same with integers in place of roots, so they are not
vacuous in a ring without the roots, such as `ℚ`.

The brackets are written without fractions, as `10⁶ r` between integers. No measured value enters.
-/

namespace QOU.Nuclear.BondWordB10Characters

open QOU.SchurWeyl

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-! ## 1. Sign lemmas

Each polynomial is written in `U = M (t - 1)`, homogeneous of its degree, so that `M = 1` gives the
polynomial and `M = 10¹²` gives its value on a rational bracket. -/

section Sign

/-- `M^7 p33 (1 + U / M)`. -/
def h33 (M U : K) : K :=
  2 * U ^ 7 + 8 * M * U ^ 6 + 18 * M ^ 2 * U ^ 5 + 24 * M ^ 3 * U ^ 4 + 21 * M ^ 4 * U ^ 3 +
    9 * M ^ 5 * U ^ 2 + M ^ 6 * U - M ^ 7

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem h33_eq (M t : K) : h33 M (M * (t - 1)) = M ^ 7 * p33 t := by
  unfold h33 p33; ring

/-- `M^10 p32 (1 + U / M)`. -/
def h32 (M U : K) : K :=
  U ^ 10 + 8 * M * U ^ 9 + 31 * M ^ 2 * U ^ 8 + 76 * M ^ 3 * U ^ 7 + 127 * M ^ 4 * U ^ 6 +
    152 * M ^ 5 * U ^ 5 + 128 * M ^ 6 * U ^ 4 + 71 * M ^ 7 * U ^ 3 +
      20 * M ^ 8 * U ^ 2 - M ^ 9 * U - 2 * M ^ 10

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem h32_eq (M t : K) : h32 M (M * (t - 1)) = M ^ 10 * p32 t := by
  unfold h32 p32; ring

/-- `M^15 r32 (1 + U / M)`. -/
def k32 (M U : K) : K :=
  -2 * U ^ 15 - 18 * M * U ^ 14 - 78 * M ^ 2 * U ^ 13 - 212 * M ^ 3 * U ^ 12 - 384 * M ^ 4 * U ^ 11
    - 435 * M ^ 5 * U ^ 10 - 159 * M ^ 6 * U ^ 9 + 461 * M ^ 7 * U ^ 8 + 1108 * M ^ 8 * U ^ 7 +
      1348 * M ^ 9 * U ^ 6 + 1060 * M ^ 10 * U ^ 5 + 540 * M ^ 11 * U ^ 4 + 155 * M ^ 12 * U ^ 3 +
        8 * M ^ 13 * U ^ 2 - 9 * M ^ 14 * U - 2 * M ^ 15

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem k32_eq (M t : K) : k32 M (M * (t - 1)) = M ^ 15 * r32 t := by
  unfold k32 r32; ring

/-- `M^3 s5 (1 + U / M)`. -/
def h5 (M U : K) : K :=
  -U ^ 3 + M ^ 2 * U + 2 * M ^ 3

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem h5_eq (M t : K) : h5 M (M * (t - 1)) = M ^ 3 * s5 t := by
  unfold h5 s5; ring

theorem h33_strictMono {M U V : K} (hM : 0 < M) (hU : 0 ≤ U) (h : U < V) : h33 M U < h33 M V := by
  have m7 := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hU h.le 7) (pow_nonneg hM.le 0)
  have m6 := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hU h.le 6) (pow_nonneg hM.le 1)
  have m5 := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hU h.le 5) (pow_nonneg hM.le 2)
  have m4 := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hU h.le 4) (pow_nonneg hM.le 3)
  have m3 := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hU h.le 3) (pow_nonneg hM.le 4)
  have m2 := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hU h.le 2) (pow_nonneg hM.le 5)
  have m1 := mul_lt_mul_of_pos_left h (pow_pos hM 6)
  unfold h33
  linarith

theorem h32_strictMono {M U V : K} (hM : 0 < M) (hU : 0 ≤ U) (hMU : M ≤ 10 * U) (h : U < V) :
    h32 M U < h32 M V := by
  have m10 := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hU h.le 10) (pow_nonneg hM.le 0)
  have m9 := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hU h.le 9) (pow_nonneg hM.le 1)
  have m8 := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hU h.le 8) (pow_nonneg hM.le 2)
  have m7 := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hU h.le 7) (pow_nonneg hM.le 3)
  have m6 := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hU h.le 6) (pow_nonneg hM.le 4)
  have m5 := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hU h.le 5) (pow_nonneg hM.le 5)
  have m4 := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hU h.le 4) (pow_nonneg hM.le 6)
  have m3 := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hU h.le 3) (pow_nonneg hM.le 7)
  have m2 : M ^ 9 * (V - U) ≤ 5 * (M ^ 8 * (V ^ 2 - U ^ 2)) := by
    have : 0 ≤ M ^ 8 * (V - U) * (5 * (V + U) - M) :=
      mul_nonneg (mul_nonneg (pow_nonneg hM.le 8) (sub_nonneg.2 h.le)) (by linarith)
    linarith [this, show M ^ 8 * (V - U) * (5 * (V + U) - M) =
      5 * (M ^ 8 * (V ^ 2 - U ^ 2)) - M ^ 9 * (V - U) by ring]
  have m1 : 0 < M ^ 9 * (V - U) := mul_pos (pow_pos hM 9) (sub_pos.2 h)
  unfold h32
  linarith

theorem h32_neg {M U : K} (hM : 0 < M) (hU : 0 ≤ U) (hMU : 10 * U ≤ M) : h32 M U < 0 := by
  have s : ∀ i k : ℕ, 10 * (M ^ i * U ^ (k + 1)) ≤ M ^ (i + 1) * U ^ k := fun i k => by
    have := mul_le_mul_of_nonneg_left hMU (mul_nonneg (pow_nonneg hM.le i) (pow_nonneg hU k))
    linarith [this, show M ^ i * U ^ k * (10 * U) = 10 * (M ^ i * U ^ (k + 1)) by ring,
      show M ^ i * U ^ k * M = M ^ (i + 1) * U ^ k by ring]
  have h0 := pow_pos hM 10
  have s9 := s 0 9
  have s8 := s 1 8
  have s7 := s 2 7
  have s6 := s 3 6
  have s5 := s 4 5
  have s4 := s 5 4
  have s3 := s 6 3
  have s2 := s 7 2
  have s1 := s 8 1
  have s0 := s 9 0
  simp only [Nat.reduceAdd, pow_zero, mul_one, one_mul, pow_one] at *
  unfold h32
  linarith

theorem k32_neg {M U : K} (hM : 0 < M) (hU : 0 ≤ U) (hMU : 5 * U ≤ M) : k32 M U < 0 := by
  have s : ∀ i k : ℕ, 5 * (M ^ i * U ^ (k + 1)) ≤ M ^ (i + 1) * U ^ k := fun i k => by
    have := mul_le_mul_of_nonneg_left hMU (mul_nonneg (pow_nonneg hM.le i) (pow_nonneg hU k))
    linarith [this, show M ^ i * U ^ k * (5 * U) = 5 * (M ^ i * U ^ (k + 1)) by ring,
      show M ^ i * U ^ k * M = M ^ (i + 1) * U ^ k by ring]
  have h0 := pow_pos hM 15
  have s7 := s 7 7
  have s6 := s 8 6
  have s5 := s 9 5
  have s4 := s 10 4
  have s3 := s 11 3
  have s2 := s 12 2
  have s1 := s 13 1
  have s0 := s 14 0
  have n9 := mul_nonneg (pow_nonneg hM.le 6) (pow_nonneg hU 9)
  have n10 := mul_nonneg (pow_nonneg hM.le 5) (pow_nonneg hU 10)
  have n11 := mul_nonneg (pow_nonneg hM.le 4) (pow_nonneg hU 11)
  have n12 := mul_nonneg (pow_nonneg hM.le 3) (pow_nonneg hU 12)
  have n13 := mul_nonneg (pow_nonneg hM.le 2) (pow_nonneg hU 13)
  have n14 := mul_nonneg (pow_nonneg hM.le 1) (pow_nonneg hU 14)
  have n15 := mul_nonneg (pow_nonneg hM.le 0) (pow_nonneg hU 15)
  simp only [Nat.reduceAdd, pow_zero, mul_one, one_mul, pow_one] at *
  unfold k32
  linarith

/-- On `1/4 ≤ u ≤ 5/4`, from the Bernstein form on that interval, whose coefficients are all
positive. -/
theorem k32_pos {M U : K} (hM : 0 < M) (h1 : M ≤ 4 * U) (h2 : 4 * U ≤ 5 * M) : 0 < k32 M U := by
  obtain ⟨S, hS⟩ : ∃ S, S = 4 * U - M := ⟨_, rfl⟩
  obtain ⟨W, hW⟩ : ∃ W, W = 5 * M - 4 * U := ⟨_, rfl⟩
  have hS0 : 0 ≤ S := by linarith
  have hW0 : 0 ≤ W := by linarith
  have key : 4 ^ 30 * k32 M U =
      2382678486 * W ^ 15 +
      130755147218 * S * W ^ 14 +
      2220866952726 * S ^ 2 * W ^ 13 +
      20148138235218 * S ^ 3 * W ^ 12 +
      116982768654254 * S ^ 4 * W ^ 11 +
      473516160973082 * S ^ 5 * W ^ 10 +
      1399167702509326 * S ^ 6 * W ^ 9 +
      3094213962352634 * S ^ 7 * W ^ 8 +
      5178210767393538 * S ^ 8 * W ^ 7 +
      6556799736219894 * S ^ 9 * W ^ 6 +
      6209947386813954 * S ^ 10 * W ^ 5 +
      4286523769368630 * S ^ 11 * W ^ 4 +
      2054224644480762 * S ^ 12 * W ^ 3 +
      622943105167006 * S ^ 13 * W ^ 2 +
      97120836536666 * S ^ 14 * W ^ 1 +
      3599581072382 * S ^ 15  := by
    subst hS hW; unfold k32; ring
  have hsum : 0 < S + W := by linarith
  have hpos : 0 < 4 ^ 30 * k32 M U := by
    rw [key]
    rcases hS0.eq_or_lt with h | h
    · have : 0 < W := by linarith
      positivity
    · positivity
  exact pos_of_mul_pos_right hpos (by positivity)

/-- Differences of consecutive powers shrink by a factor of two per step when `4 V ≤ M`. -/
theorem pow_diff_step {M U V : K} (hU : 0 ≤ U) (h : U < V) (hV : 4 * V ≤ M) (k : ℕ) :
    2 * (V ^ (k + 2) - U ^ (k + 2)) ≤ M * (V ^ (k + 1) - U ^ (k + 1)) := by
  have hd : 0 ≤ V - U := sub_nonneg.2 h.le
  have hV0 : 0 ≤ V := hU.trans h.le
  have hk : U ^ k ≤ V ^ k := pow_le_pow_left₀ hU h.le k
  have a : U ^ k * (V - U) ≤ V ^ (k + 1) - U ^ (k + 1) := by
    have := mul_nonneg hV0 (sub_nonneg.2 hk)
    linarith [this, show V ^ (k + 1) - U ^ (k + 1) - U ^ k * (V - U) = V * (V ^ k - U ^ k) by ring]
  have b := mul_nonneg (sub_nonneg.2 hV) (sub_nonneg.2 (pow_le_pow_left₀ hU h.le (k + 1)))
  have c := mul_nonneg (show 0 ≤ M - 4 * U by linarith) (mul_nonneg (pow_nonneg hU k) hd)
  have d := mul_le_mul_of_nonneg_left a (show 0 ≤ M by linarith)
  have e : 4 * (V ^ (k + 2) - U ^ (k + 2)) =
      4 * V * (V ^ (k + 1) - U ^ (k + 1)) + 4 * U * (U ^ k * (V - U)) := by ring
  linarith [b, c, d, e, show (M - 4 * V) * (V ^ (k + 1) - U ^ (k + 1)) =
      M * (V ^ (k + 1) - U ^ (k + 1)) - 4 * V * (V ^ (k + 1) - U ^ (k + 1)) by ring,
    show (M - 4 * U) * (U ^ k * (V - U)) =
      M * (U ^ k * (V - U)) - 4 * U * (U ^ k * (V - U)) by ring]

theorem k32_strictMono {M U V : K} (hU : 0 ≤ U) (hMU : M ≤ 5 * U) (h : U < V) (hV : 4 * V ≤ M) :
    k32 M U < k32 M V := by
  have hM : 0 < M := by linarith
  have st : ∀ i k : ℕ, 2 * (M ^ i * V ^ (k + 2) - M ^ i * U ^ (k + 2)) ≤
      M ^ (i + 1) * V ^ (k + 1) - M ^ (i + 1) * U ^ (k + 1) := fun i k => by
    have := mul_le_mul_of_nonneg_left (pow_diff_step hU h hV k) (pow_nonneg hM.le i)
    linarith [this, show M ^ i * (2 * (V ^ (k + 2) - U ^ (k + 2))) =
        2 * (M ^ i * V ^ (k + 2) - M ^ i * U ^ (k + 2)) by ring,
      show M ^ i * (M * (V ^ (k + 1) - U ^ (k + 1))) =
        M ^ (i + 1) * V ^ (k + 1) - M ^ (i + 1) * U ^ (k + 1) by ring]
  have t8 := st 6 7
  have t9 := st 5 8
  have t10 := st 4 9
  have t11 := st 3 10
  have t12 := st 2 11
  have t13 := st 1 12
  have t14 := st 0 13
  have m2 := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hU h.le 2) (pow_nonneg hM.le 13)
  have m4 := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hU h.le 4) (pow_nonneg hM.le 11)
  have m5 := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hU h.le 5) (pow_nonneg hM.le 10)
  have m6 := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hU h.le 6) (pow_nonneg hM.le 9)
  have m7 := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hU h.le 7) (pow_nonneg hM.le 8)
  have m8 := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hU h.le 8) (pow_nonneg hM.le 7)
  have hd : 0 < M ^ 14 * (V - U) := mul_pos (pow_pos hM 14) (sub_pos.2 h)
  have m3 : 3 * (M ^ 14 * (V - U)) ≤ 25 * (M ^ 12 * V ^ 3 - M ^ 12 * U ^ 3) := by
    have a : 0 ≤ (5 * U - M) * (5 * U + M) := mul_nonneg (by linarith) (by linarith)
    have b : 0 ≤ (V - U) * (V + 2 * U) := mul_nonneg (sub_nonneg.2 h.le) (by linarith)
    have c := mul_nonneg (mul_nonneg (pow_nonneg hM.le 12) (sub_nonneg.2 h.le))
      (show 0 ≤ 3 * ((5 * U - M) * (5 * U + M)) + 25 * ((V - U) * (V + 2 * U)) by linarith)
    linarith [c, show M ^ 12 * (V - U) *
        (3 * ((5 * U - M) * (5 * U + M)) + 25 * ((V - U) * (V + 2 * U))) =
      25 * (M ^ 12 * V ^ 3 - M ^ 12 * U ^ 3) - 3 * (M ^ 14 * (V - U)) by ring]
  simp only [Nat.reduceAdd, pow_zero, one_mul, pow_one] at *
  unfold k32
  linarith

/-- Two values of `h5` differ by a positive multiple of `W - U`, once one of the points is a root.
-/
theorem h5_sign {U W : K} (hU : 0 ≤ U) (hW : 0 ≤ W) (h0 : h5 1 W = 0) : 0 ≤ h5 1 U ↔ U ≤ W := by
  have e0 : W ^ 3 = W + 2 := by unfold h5 at h0; linarith
  have hW1 : 1 < W := by
    by_contra hn
    have : W ^ 3 ≤ W := by
      have := mul_nonneg hW (mul_nonneg (sub_nonneg.2 (not_lt.1 hn)) (show 0 ≤ 1 + W by linarith))
      linarith [this, show W * ((1 - W) * (1 + W)) = W - W ^ 3 by ring]
    linarith
  have hf : 0 < W ^ 2 + W * U + U ^ 2 - 1 := by
    have := mul_pos (sub_pos.2 hW1) (show 0 < W + 1 by linarith)
    have := mul_nonneg hW hU
    have := sq_nonneg U
    linarith [show (W - 1) * (W + 1) = W ^ 2 - 1 by ring]
  have e : h5 1 U = (W - U) * (W ^ 2 + W * U + U ^ 2 - 1) := by
    unfold h5; linear_combination -e0
  rw [e, mul_nonneg_iff_of_pos_right hf, sub_nonneg]

end Sign

/-! ## 2. Roots and brackets -/

section Roots
variable {q r : K}

theorem sq_sub_nonneg (h : 1 ≤ q) : 0 ≤ 1 * (q ^ 2 - 1) := by
  have := mul_nonneg (sub_nonneg.2 h) (show 0 ≤ q + 1 by linarith)
  linarith [show (q - 1) * (q + 1) = q ^ 2 - 1 by ring]

theorem sq_sub_lt (hq : 1 ≤ q) (h : q < r) : 1 * (q ^ 2 - 1) < 1 * (r ^ 2 - 1) := by
  have := mul_pos (sub_pos.2 h) (show 0 < r + q by linarith)
  linarith [show (r - q) * (r + q) = r ^ 2 - q ^ 2 by ring]

/-- From a strictly increasing function: the sign changes exactly at the root. -/
theorem nonneg_iff_of_mono {f : K → K} (hr0 : f r = 0) (hlt : q < r → f q < f r)
    (hgt : r < q → f r < f q) : 0 ≤ f q ↔ r ≤ q := by
  constructor
  · intro h
    by_contra hn
    have := hlt (not_le.1 hn)
    linarith
  · intro h
    rcases h.eq_or_lt with rfl | h
    · exact hr0.ge
    · have := hgt h
      linarith

theorem p33_nonneg_iff (hq : 1 ≤ q) (hr : 1 ≤ r) (h0 : p33 (r ^ 2) = 0) :
    0 ≤ p33 (q ^ 2) ↔ r ≤ q := by
  have m : ∀ {a b : K}, 1 ≤ a → a < b → p33 (a ^ 2) < p33 (b ^ 2) := fun {a b} ha hab => by
    have e : ∀ x : K, h33 1 (1 * (x ^ 2 - 1)) = p33 (x ^ 2) := fun x => by rw [h33_eq]; ring
    simpa only [e] using h33_strictMono one_pos (sq_sub_nonneg ha) (sq_sub_lt ha hab)
  exact nonneg_iff_of_mono (f := fun x => p33 (x ^ 2)) h0 (m hq) (m hr)

/-- `10⁶ x ≤ n` bounds `10¹² (x² - 1)`. -/
theorem sq_le_of_le {x : K} (hx : 1 ≤ x) {n : ℕ} (h : 10 ^ 6 * x ≤ n) :
    10 ^ 12 * (x ^ 2 - 1) ≤ (n : K) ^ 2 - 10 ^ 12 := by
  have := pow_le_pow_left₀ (show 0 ≤ 10 ^ 6 * x by positivity) h 2
  linarith [show (10 ^ 6 * x) ^ 2 = 10 ^ 12 * x ^ 2 by ring]

theorem le_sq_of_le {x : K} {n : ℕ} (h : (n : K) ≤ 10 ^ 6 * x) :
    (n : K) ^ 2 - 10 ^ 12 ≤ 10 ^ 12 * (x ^ 2 - 1) := by
  have := pow_le_pow_left₀ (Nat.cast_nonneg n) h 2
  linarith [show (10 ^ 6 * x) ^ 2 = 10 ^ 12 * x ^ 2 by ring]

theorem big_nonneg {x : K} (hx : 1 ≤ x) : 0 ≤ (10 : K) ^ 12 * (x ^ 2 - 1) :=
  mul_nonneg (by positivity) (by simpa using sq_sub_nonneg hx)

/-- A number above an integer larger than `10⁶` is at least one. -/
theorem one_le_of_le {n : ℕ} (hn : 10 ^ 6 ≤ n) (h : (n : K) ≤ 10 ^ 6 * q) : 1 ≤ q := by
  have h' : (10 : K) ^ 6 ≤ n := by exact_mod_cast hn
  have := le_of_mul_le_mul_left (show (10 : K) ^ 6 * 1 ≤ 10 ^ 6 * q by linarith) (by positivity)
  exact this

/-- Below the bracket. -/
theorem p33_neg (h1 : 1 ≤ q) (h : 10 ^ 6 * q ≤ 1107134) : p33 (q ^ 2) < 0 := by
  have hU := sq_le_of_le h1 (n := 1107134) (by rw [Nat.cast_ofNat]; exact h)
  have hv : h33 (10 ^ 12) (((1107134 : ℕ) : K) ^ 2 - 10 ^ 12) < 0 := by norm_num [h33]
  refine neg_of_mul_neg_right (a := (10 ^ 12 : K) ^ 7) ?_ (by positivity)
  rw [← h33_eq]
  rcases hU.eq_or_lt with e | e
  · rwa [e]
  · exact (h33_strictMono (by positivity) (big_nonneg h1) e).trans hv

/-- Above the bracket. -/
theorem p33_pos (h : 1107135 ≤ 10 ^ 6 * q) : 0 < p33 (q ^ 2) := by
  have h' : ((1107135 : ℕ) : K) ≤ 10 ^ 6 * q := by rw [Nat.cast_ofNat]; exact h
  have h1 := one_le_of_le (by norm_num) h'
  have hU := le_sq_of_le h'
  have hv : 0 < h33 (10 ^ 12) (((1107135 : ℕ) : K) ^ 2 - 10 ^ 12) := by norm_num [h33]
  refine pos_of_mul_pos_right (a := (10 ^ 12 : K) ^ 7) ?_ (by positivity)
  rw [← h33_eq]
  rcases hU.eq_or_lt with e | e
  · rwa [← e]
  · exact hv.trans (h33_strictMono (by positivity) (by norm_num) e)

/-- **Bracket for the `B10` threshold.** -/
theorem p33_root_bracket (hr : 1 ≤ r) (h0 : p33 (r ^ 2) = 0) :
    1107134 < 10 ^ 6 * r ∧ 10 ^ 6 * r < 1107135 := by
  constructor <;> by_contra hn <;> rw [not_lt] at hn
  · exact absurd h0 (p33_neg hr hn).ne
  · exact absurd h0 (p33_pos hn).ne'

/-- `p32` is negative up to `t = 11/10` and increasing from there. -/
theorem p32_nonneg_iff (hq : 1 ≤ q) (hr : 1 ≤ r) (h0 : p32 (r ^ 2) = 0) :
    0 ≤ p32 (q ^ 2) ↔ r ≤ q := by
  have e : ∀ x : K, h32 1 (1 * (x ^ 2 - 1)) = p32 (x ^ 2) := fun x => by rw [h32_eq]; ring
  have hR : 1 ≤ 10 * (1 * (r ^ 2 - 1)) := by
    by_contra hn
    have := h32_neg one_pos (sq_sub_nonneg hr) (not_le.1 hn).le
    rw [e, h0] at this
    exact lt_irrefl _ this
  refine nonneg_iff_of_mono (f := fun x => p32 (x ^ 2)) h0 (fun h => ?_) (fun h => ?_)
  · rcases le_total 1 (10 * (1 * (q ^ 2 - 1))) with hc | hc
    · simpa only [e] using h32_strictMono one_pos (sq_sub_nonneg hq) hc (sq_sub_lt hq h)
    · have := h32_neg one_pos (sq_sub_nonneg hq) hc
      rw [e] at this
      change p32 (q ^ 2) < p32 (r ^ 2)
      rwa [h0]
  · simpa only [e] using h32_strictMono one_pos (sq_sub_nonneg hr) hR (sq_sub_lt hr h)

/-- Below the bracket. -/
theorem p32_neg (h1 : 1 ≤ q) (h : 10 ^ 6 * q ≤ 1106279) : p32 (q ^ 2) < 0 := by
  have hU := sq_le_of_le h1 (n := 1106279) (by rw [Nat.cast_ofNat]; exact h)
  have hv : h32 (10 ^ 12) (((1106279 : ℕ) : K) ^ 2 - 10 ^ 12) < 0 := by norm_num [h32]
  refine neg_of_mul_neg_right (a := (10 ^ 12 : K) ^ 10) ?_ (by positivity)
  rw [← h32_eq]
  rcases le_total (10 * ((10 : K) ^ 12 * (q ^ 2 - 1))) (10 ^ 12) with hc | hc
  · exact h32_neg (by positivity) (big_nonneg h1) hc
  · rcases hU.eq_or_lt with e | e
    · rwa [e]
    · exact (h32_strictMono (by positivity) (big_nonneg h1) hc e).trans hv

/-- Above the bracket. -/
theorem p32_pos (h : 1106280 ≤ 10 ^ 6 * q) : 0 < p32 (q ^ 2) := by
  have h' : ((1106280 : ℕ) : K) ≤ 10 ^ 6 * q := by rw [Nat.cast_ofNat]; exact h
  have h1 := one_le_of_le (by norm_num) h'
  have hU := le_sq_of_le h'
  have hv : 0 < h32 (10 ^ 12) (((1106280 : ℕ) : K) ^ 2 - 10 ^ 12) := by norm_num [h32]
  refine pos_of_mul_pos_right (a := (10 ^ 12 : K) ^ 10) ?_ (by positivity)
  rw [← h32_eq]
  rcases hU.eq_or_lt with e | e
  · rwa [← e]
  · exact hv.trans (h32_strictMono (by positivity) (by norm_num) (by norm_num) e)

/-- **Bracket for the `(3,2)` threshold of `B10`.** -/
theorem p32_root_bracket (hr : 1 ≤ r) (h0 : p32 (r ^ 2) = 0) :
    1106279 < 10 ^ 6 * r ∧ 10 ^ 6 * r < 1106280 := by
  constructor <;> by_contra hn <;> rw [not_lt] at hn
  · exact absurd h0 (p32_neg hr hn).ne
  · exact absurd h0 (p32_pos hn).ne'

theorem sq_sub_le_of_two_mul (hq : 1 ≤ q) (h : 2 * q ≤ 3) : 4 * (1 * (q ^ 2 - 1)) ≤ 5 * 1 := by
  have := mul_nonneg (sub_nonneg.2 h) (show 0 ≤ 3 + 2 * q by linarith)
  linarith [show (3 - 2 * q) * (3 + 2 * q) = 9 - 4 * q ^ 2 by ring]

/-- `r32` on `1 ≤ q ≤ 3/2`: negative, then increasing through its root, then positive. -/
theorem r32_nonneg_iff (hq : 1 ≤ q) (hq' : 2 * q ≤ 3) (hr : 1 ≤ r) (hr' : 2 * r ≤ 3)
    (h0 : r32 (r ^ 2) = 0) : 0 ≤ r32 (q ^ 2) ↔ r ≤ q := by
  have e : ∀ x : K, k32 1 (1 * (x ^ 2 - 1)) = r32 (x ^ 2) := fun x => by rw [k32_eq]; ring
  have hR : 1 ≤ 5 * (1 * (r ^ 2 - 1)) := by
    by_contra hn
    have := k32_neg one_pos (sq_sub_nonneg hr) (not_le.1 hn).le
    rw [e, h0] at this
    exact lt_irrefl _ this
  have hR' : 4 * (1 * (r ^ 2 - 1)) ≤ 1 := by
    by_contra hn
    have := k32_pos one_pos (not_le.1 hn).le (sq_sub_le_of_two_mul hr hr')
    rw [e, h0] at this
    exact lt_irrefl _ this
  refine nonneg_iff_of_mono (f := fun x => r32 (x ^ 2)) h0 (fun h => ?_) (fun h => ?_)
  · rcases le_total 1 (5 * (1 * (q ^ 2 - 1))) with hc | hc
    · simpa only [e] using k32_strictMono (sq_sub_nonneg hq) hc (sq_sub_lt hq h) hR'
    · have := k32_neg one_pos (sq_sub_nonneg hq) hc
      rw [e] at this
      change r32 (q ^ 2) < r32 (r ^ 2)
      rwa [h0]
  · rcases le_total (4 * (1 * (q ^ 2 - 1))) 1 with hc | hc
    · simpa only [e] using k32_strictMono (sq_sub_nonneg hr) hR (sq_sub_lt hr h) hc
    · have := k32_pos one_pos hc (sq_sub_le_of_two_mul hq hq')
      rw [e] at this
      change r32 (r ^ 2) < r32 (q ^ 2)
      rwa [h0]

/-- Below the bracket. -/
theorem r32_neg (h1 : 1 ≤ q) (h : 10 ^ 6 * q ≤ 1104127) : r32 (q ^ 2) < 0 := by
  have hU := sq_le_of_le h1 (n := 1104127) (by rw [Nat.cast_ofNat]; exact h)
  have hv : k32 (10 ^ 12) (((1104127 : ℕ) : K) ^ 2 - 10 ^ 12) < 0 := by norm_num [k32]
  refine neg_of_mul_neg_right (a := (10 ^ 12 : K) ^ 15) ?_ (by positivity)
  rw [← k32_eq]
  rcases le_total (5 * ((10 : K) ^ 12 * (q ^ 2 - 1))) (10 ^ 12) with hc | hc
  · exact k32_neg (by positivity) (big_nonneg h1) hc
  · rcases hU.eq_or_lt with e | e
    · rwa [e]
    · exact (k32_strictMono (big_nonneg h1) hc e (by norm_num)).trans hv

/-- Above the bracket, up to `3/2`. -/
theorem r32_pos (h : 1104128 ≤ 10 ^ 6 * q) (h2 : 2 * q ≤ 3) : 0 < r32 (q ^ 2) := by
  have h' : ((1104128 : ℕ) : K) ≤ 10 ^ 6 * q := by rw [Nat.cast_ofNat]; exact h
  have h1 := one_le_of_le (by norm_num) h'
  have hU := le_sq_of_le h'
  have hv : 0 < k32 (10 ^ 12) (((1104128 : ℕ) : K) ^ 2 - 10 ^ 12) := by norm_num [k32]
  refine pos_of_mul_pos_right (a := (10 ^ 12 : K) ^ 15) ?_ (by positivity)
  rw [← k32_eq]
  rcases le_total (4 * ((10 : K) ^ 12 * (q ^ 2 - 1))) (10 ^ 12) with hc | hc
  · rcases hU.eq_or_lt with e | e
    · rwa [← e]
    · exact hv.trans (k32_strictMono (by norm_num) (by norm_num) e hc)
  · exact k32_pos (by positivity) hc (by linarith [sq_sub_le_of_two_mul h1 h2])

/-- **Bracket for the threshold of the reverse word.** -/
theorem r32_root_bracket (hr : 1 ≤ r) (hr' : 2 * r ≤ 3) (h0 : r32 (r ^ 2) = 0) :
    1104127 < 10 ^ 6 * r ∧ 10 ^ 6 * r < 1104128 := by
  constructor <;> by_contra hn <;> rw [not_lt] at hn
  · exact absurd h0 (r32_neg hr hn).ne
  · exact absurd h0 (r32_pos hn hr').ne'

theorem s5_nonneg_iff (hq : 1 ≤ q) (hr : 1 ≤ r) (h0 : s5 (r ^ 2) = 0) :
    0 ≤ s5 (q ^ 2) ↔ q ≤ r := by
  have e : ∀ x : K, h5 1 (1 * (x ^ 2 - 1)) = s5 (x ^ 2) := fun x => by rw [h5_eq]; ring
  have h := h5_sign (sq_sub_nonneg hq) (sq_sub_nonneg hr) (by rw [e, h0])
  rw [e] at h
  rw [h]
  constructor
  · intro h'
    by_contra hn
    exact absurd (sq_sub_lt hr (not_le.1 hn)) (not_lt.2 h')
  · intro h'
    rcases h'.eq_or_lt with rfl | h'
    · exact le_rfl
    · exact (sq_sub_lt hq h').le

/-- `U³ - M² U` increases for `U ≥ M`. -/
theorem h5_anti {M U V : K} (hM : 0 < M) (hU : M ≤ U) (h : U ≤ V) : h5 M V ≤ h5 M U := by
  have a := mul_nonneg (sub_nonneg.2 hU) (show 0 ≤ U + M by linarith)
  have b := mul_nonneg (show 0 ≤ V by linarith) (show 0 ≤ U by linarith)
  have c := mul_nonneg (sub_nonneg.2 h) (show 0 ≤ V ^ 2 + V * U + U ^ 2 - M ^ 2 by
    linarith [sq_nonneg V, show (U - M) * (U + M) = U ^ 2 - M ^ 2 by ring])
  have d : h5 M U - h5 M V = (V - U) * (V ^ 2 + V * U + U ^ 2 - M ^ 2) := by unfold h5; ring
  linarith

/-- Below the bracket. -/
theorem s5_pos (h1 : 1 ≤ q) (h : 10 ^ 6 * q ≤ 1587885) : 0 < s5 (q ^ 2) := by
  have hU := sq_le_of_le h1 (n := 1587885) (by rw [Nat.cast_ofNat]; exact h)
  have hv : 0 < h5 (10 ^ 12) (((1587885 : ℕ) : K) ^ 2 - 10 ^ 12) := by norm_num [h5]
  refine pos_of_mul_pos_right (a := (10 ^ 12 : K) ^ 3) ?_ (by positivity)
  rw [← h5_eq]
  have h0 := big_nonneg h1
  rcases le_total ((10 : K) ^ 12) (10 ^ 12 * (q ^ 2 - 1)) with hc | hc
  · exact hv.trans_le (h5_anti (by positivity) hc hU)
  · generalize (10 : K) ^ 12 * (q ^ 2 - 1) = U at h0 hc
    have hM : (0 : K) < 10 ^ 12 := by positivity
    generalize (10 : K) ^ 12 = M at hc hM
    have := mul_nonneg h0 (mul_nonneg (sub_nonneg.2 hc) (show 0 ≤ M + U by linarith))
    have := pow_pos hM 3
    unfold h5
    linarith [show U * ((M - U) * (M + U)) = M ^ 2 * U - U ^ 3 by ring]

/-- Above the bracket. -/
theorem s5_neg (h : 1587886 ≤ 10 ^ 6 * q) : s5 (q ^ 2) < 0 := by
  have h' : ((1587886 : ℕ) : K) ≤ 10 ^ 6 * q := by rw [Nat.cast_ofNat]; exact h
  have hU := le_sq_of_le h'
  have hv : h5 (10 ^ 12) (((1587886 : ℕ) : K) ^ 2 - 10 ^ 12) < 0 := by norm_num [h5]
  refine neg_of_mul_neg_right (a := (10 ^ 12 : K) ^ 3) ?_ (by positivity)
  rw [← h5_eq]
  exact (h5_anti (by positivity) (by norm_num) hU).trans_lt hv

/-- **Bracket for the upper end of the window.** -/
theorem s5_root_bracket (hr : 1 ≤ r) (h0 : s5 (r ^ 2) = 0) :
    1587885 < 10 ^ 6 * r ∧ 10 ^ 6 * r < 1587886 := by
  constructor <;> by_contra hn <;> rw [not_lt] at hn
  · exact absurd h0 (s5_pos hr hn).ne'
  · exact absurd h0 (s5_neg hn).ne

end Roots

/-! ## 3. The characters -/

section Main
variable {q qi r r' z : K}

theorem nonneg_iff_of_mul_eq {a x N : K} (ha : 0 < a) (h : a * x = N) : 0 ≤ x ↔ 0 ≤ N := by
  rw [← h, mul_nonneg_iff_of_pos_left ha]

/-- **Threshold of the `(3,3)` character of `B10`.** -/
theorem trace33_b10_nonneg_iff (hq : q * qi = 1) (h1 : 1 ≤ q) (hr : 1 ≤ r)
    (h0 : p33 (r ^ 2) = 0) :
    0 ≤ char33 hq (free6 q qi * b10 q qi 5 (by omega)) ↔ r ≤ q :=
  (nonneg_iff_of_mul_eq (by positivity) (trace33_b10 hq)).trans (p33_nonneg_iff h1 hr h0)

/-- **Threshold of the `(3,2)` character of `B10`.** It is below the one of `(3,3)`, by the two
brackets. -/
theorem trace32_b10_nonneg_iff (hq : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (h1 : 1 ≤ q)
    (hr : 1 ≤ r) (h0 : p32 (r ^ 2) = 0) :
    0 ≤ char32 hq (OcneanuExpectationHecke.condExp q qi z 4
      (free6 q qi * b10 q qi 5 (by omega))) ↔ r ≤ q := by
  have h := trace32_b10 hq hz
  rw [← mul_assoc] at h
  exact (nonneg_iff_of_mul_eq (by positivity) h).trans (p32_nonneg_iff h1 hr h0)

/-- **Threshold of the `(3,2)` character of the reverse word**, for `q ≤ 3/2`. -/
theorem trace32_b10rev_nonneg_iff (hq : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (h1 : 1 ≤ q)
    (h2 : 2 * q ≤ 3) (hr : 1 ≤ r) (hr' : 2 * r ≤ 3) (h0 : r32 (r ^ 2) = 0) :
    0 ≤ char32 hq (OcneanuExpectationHecke.condExp q qi z 4
      (free6 q qi * b10rev q qi 5 (by omega))) ↔ r ≤ q := by
  have h := trace32_b10rev hq hz
  rw [← mul_assoc] at h
  exact (nonneg_iff_of_mul_eq (by positivity) h).trans (r32_nonneg_iff h1 h2 hr hr' h0)

/-- **Upper end, from the `(5)` character**, for `B10`. -/
theorem trace5_b10_nonneg_iff (hq : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (h1 : 1 ≤ q)
    (hr : 1 ≤ r) (h0 : s5 (r ^ 2) = 0) :
    0 ≤ rep5 q qi (OcneanuExpectationHecke.condExp q qi z 4
      (free6 q qi * b10 q qi 5 (by omega))) ↔ q ≤ r := by
  rw [← incl_b10]
  exact (nonneg_iff_of_mul_eq (by positivity) (trace5_word hq hz _ (rep5_b10 hq))).trans
    (s5_nonneg_iff h1 hr h0)

/-- **Upper end, from the `(5)` character**, for the reverse word. -/
theorem trace5_b10rev_nonneg_iff (hq : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (h1 : 1 ≤ q)
    (hr : 1 ≤ r) (h0 : s5 (r ^ 2) = 0) :
    0 ≤ rep5 q qi (OcneanuExpectationHecke.condExp q qi z 4
      (free6 q qi * b10rev q qi 5 (by omega))) ↔ q ≤ r := by
  rw [← incl_b10rev]
  exact (nonneg_iff_of_mul_eq (by positivity) (trace5_word hq hz _ (rep5_b10rev hq))).trans
    (s5_nonneg_iff h1 hr h0)

/-- **`B10` can pass reading 3 only inside a window.** If its `(3,3)` character on six strands and
its `(5)` character on five are non-negative at `q ≥ 1`, then `r ≤ q ≤ r'`. -/
theorem b10_window (hq : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (h1 : 1 ≤ q) (hr : 1 ≤ r)
    (h0 : p33 (r ^ 2) = 0) (hr' : 1 ≤ r') (h0' : s5 (r' ^ 2) = 0)
    (a : 0 ≤ char33 hq (free6 q qi * b10 q qi 5 (by omega)))
    (b : 0 ≤ rep5 q qi (OcneanuExpectationHecke.condExp q qi z 4
      (free6 q qi * b10 q qi 5 (by omega)))) : r ≤ q ∧ q ≤ r' :=
  ⟨(trace33_b10_nonneg_iff hq h1 hr h0).1 a, (trace5_b10_nonneg_iff hq hz h1 hr' h0').1 b⟩

/-- **The same for the reverse word.** Above `3/2` the lower bound is immediate. -/
theorem b10rev_window (hq : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (h1 : 1 ≤ q) (hr : 1 ≤ r)
    (hr2 : 2 * r ≤ 3) (h0 : r32 (r ^ 2) = 0) (hr' : 1 ≤ r') (h0' : s5 (r' ^ 2) = 0)
    (a : 0 ≤ char32 hq (OcneanuExpectationHecke.condExp q qi z 4
      (free6 q qi * b10rev q qi 5 (by omega))))
    (b : 0 ≤ rep5 q qi (OcneanuExpectationHecke.condExp q qi z 4
      (free6 q qi * b10rev q qi 5 (by omega)))) : r ≤ q ∧ q ≤ r' := by
  refine ⟨?_, (trace5_b10rev_nonneg_iff hq hz h1 hr' h0').1 b⟩
  rcases le_total (2 * q) 3 with h2 | h2
  · exact (trace32_b10rev_nonneg_iff hq hz h1 h2 hr hr2 h0).1 a
  · linarith

/-- **`B10` fails outside the bracketed window**, with no root named: below `1.107134` its `(3,3)`
character is negative, and above `1.587886` its `(5)` character is. -/
theorem b10_fails (hq : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (h1 : 1 ≤ q)
    (h : 10 ^ 6 * q ≤ 1107134 ∨ 1587886 ≤ 10 ^ 6 * q) :
    char33 hq (free6 q qi * b10 q qi 5 (by omega)) < 0 ∨
      rep5 q qi (OcneanuExpectationHecke.condExp q qi z 4
        (free6 q qi * b10 q qi 5 (by omega))) < 0 := by
  rcases h with h | h
  · left
    rw [← not_le, nonneg_iff_of_mul_eq (by positivity) (trace33_b10 hq), not_le]
    exact p33_neg h1 h
  · right
    rw [← incl_b10, ← not_le,
      nonneg_iff_of_mul_eq (by positivity) (trace5_word hq hz _ (rep5_b10 hq)), not_le]
    exact s5_neg h

/-- **The reverse word fails outside its bracketed window.** -/
theorem b10rev_fails (hq : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (h1 : 1 ≤ q)
    (h : 10 ^ 6 * q ≤ 1104127 ∨ 1587886 ≤ 10 ^ 6 * q) :
    char32 hq (OcneanuExpectationHecke.condExp q qi z 4
        (free6 q qi * b10rev q qi 5 (by omega))) < 0 ∨
      rep5 q qi (OcneanuExpectationHecke.condExp q qi z 4
        (free6 q qi * b10rev q qi 5 (by omega))) < 0 := by
  rcases h with h | h
  · left
    have e := trace32_b10rev hq hz
    rw [← mul_assoc] at e
    rw [← not_le, nonneg_iff_of_mul_eq (by positivity) e, not_le]
    exact r32_neg h1 h
  · right
    rw [← incl_b10rev, ← not_le,
      nonneg_iff_of_mul_eq (by positivity) (trace5_word hq hz _ (rep5_b10rev hq)), not_le]
    exact s5_neg h

end Main

end QOU.Nuclear.BondWordB10Characters
