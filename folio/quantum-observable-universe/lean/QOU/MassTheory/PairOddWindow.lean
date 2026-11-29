import QOU.MassTheory.PairOddBound

/-!
# Every odd bonded pair fails on the nucleon window

On the window between the pair edge `x = (√19 − 3)/2` and the nucleon edge `x = √3 − 1`, the
`(4,2)` character of every odd pair `(3,3,m)` is negative: no odd pair is confined there, for any
`m`. This was a numerical observation (the threshold of `PairOddBound` is negative on a grid);
here it is a theorem, on the slightly larger interval `2/3 ≤ x ≤ 3/4`.

The argument uses no threshold. Write `χ_{k+1} = a + bμᵏ + cνᵏ` (`PairOddFails.closed_form`). For
even `k`, `μᵏ ≥ 1` and `0 ≤ νᵏ ≤ 1`. On the interval `b < 0` and `c > 0`, so
`χ_{k+1} ≤ a + b + c = χ₁ < 0`. The sign of `c` is the sign of the `ν`-mode
`χ₃ − (1+μ)χ₂ + μχ₁ = A(x) + B(x)√(x(x+4))` with `A < 0 < B`; it is negative exactly when
`A² > B²·x(x+4)`, a polynomial inequality checked on the interval by expanding in `s = 12x − 8`.
-/

namespace QOU.Mass.PairOddWindow

open QOU.Mass.PairOddFails QOU.Mass.PairOddBound QOU.Mass.PairCharsTL6 QOU.Mass.BondCubicTL6

/-- The degree-11 factor whose sign decides the `ν`-mode: `A² − B²x(x+4) = −x·p(x)`. -/
def pNu (x : ℝ) : ℝ :=
  x ^ 11 + 8 * x ^ 10 + 10 * x ^ 9 - 70 * x ^ 8 - 254 * x ^ 7 - 260 * x ^ 6 + 68 * x ^ 5 +
    192 * x ^ 4 - 112 * x ^ 3 - 188 * x ^ 2 + 32 * x + 64

theorem pNu_neg {x : ℝ} (h1 : 2 / 3 ≤ x) (h2 : x ≤ 3 / 4) : pNu x < 0 := by
  set s := 12 * x - 8 with hs
  have hx : x = 2 / 3 + s / 12 := by rw [hs]; ring
  have s0 : 0 ≤ s := by rw [hs]; linarith
  have s1 : s ≤ 1 := by rw [hs]; linarith
  have p2 := pow_nonneg s0 2
  have p3 := pow_nonneg s0 3
  have p4 := pow_nonneg s0 4
  have p5 := pow_nonneg s0 5
  have p6 := pow_nonneg s0 6
  have p7 := pow_nonneg s0 7
  have q8 := pow_le_one₀ s0 s1 (n := 8)
  have q9 := pow_le_one₀ s0 s1 (n := 9)
  have q10 := pow_le_one₀ s0 s1 (n := 10)
  have q11 := pow_le_one₀ s0 s1 (n := 11)
  rw [pNu, hx]
  ring_nf
  linarith

theorem chi42_1_neg {x : ℝ} (h1 : 2 / 3 ≤ x) : chi42_1 x < 0 := by
  have hx : 0 < x := by linarith
  simp only [chi42_1]
  nlinarith [pow_pos hx 3, pow_pos hx 4]

/-- The `ν`-mode is negative on the interval. -/
theorem nuMode_neg {x : ℝ} (h1 : 2 / 3 ≤ x) (h2 : x ≤ 3 / 4) :
    chi42_3 x - (1 + muR x) * chi42_2 x + muR x * chi42_1 x < 0 := by
  have hx : 0 < x := by linarith
  set r := Real.sqrt (x * (x + 4)) with hrdef
  have hr : 0 ≤ r := Real.sqrt_nonneg _
  have hr2 : r ^ 2 = x * (x + 4) := Real.sq_sqrt (by positivity)
  set A := -x * (x ^ 7 + 10 * x ^ 6 + 34 * x ^ 5 + 44 * x ^ 4 + 8 * x ^ 3 - 12 * x ^ 2 +
    22 * x + 24) / 2 with hA
  set B := (x ^ 7 + 8 * x ^ 6 + 20 * x ^ 5 + 16 * x ^ 4 - 4 * x ^ 3 - 4 * x ^ 2 + 10 * x + 8) / 2
    with hB
  have key : chi42_3 x - (1 + muR x) * chi42_2 x + muR x * chi42_1 x = A + B * r := by
    simp only [muR, chi42_1, chi42_2, chi42_3, hA, hB, ← hrdef]; ring
  have hAneg : A < 0 := by
    have h3 := pow_pos hx 3
    have h4 := pow_pos hx 4
    have h5 := pow_pos hx 5
    have h6 := pow_pos hx 6
    have h7 := pow_pos hx 7
    have hP : 0 < x ^ 7 + 10 * x ^ 6 + 34 * x ^ 5 + 44 * x ^ 4 + 8 * x ^ 3 - 12 * x ^ 2 +
        22 * x + 24 := by nlinarith [mul_pos hx (sq_pos_of_pos hx), sq_nonneg (x - 3 / 4)]
    have := mul_pos hx hP
    rw [hA]; linarith
  have hsq : A ^ 2 - B ^ 2 * (x * (x + 4)) = -x * pNu x := by
    simp only [hA, hB, pNu]; ring
  have hpos : (B * r) ^ 2 < A ^ 2 := by
    have := pNu_neg h1 h2
    rw [mul_pow, hr2]; nlinarith [mul_pos hx (neg_pos.mpr this)]
  rw [key]
  have hBr : B * r < -A := by
    by_contra hc
    push_neg at hc
    have : A ^ 2 ≤ (B * r) ^ 2 := by nlinarith
    linarith
  linarith

/-- **Every odd pair fails on the interval.** For a sequence with the bond recurrence and the
`(4,2)` initial values, `t k < 0` for every even `k`, when `2/3 ≤ x ≤ 3/4`. -/
theorem all_odd_fail {x : ℝ} (h1 : 2 / 3 ≤ x) (h2 : x ≤ 3 / 4) {t : ℕ → ℝ} (ht : BondRec x t)
    (h1t : t 0 = chi42_1 x) (h2t : t 1 = chi42_2 x) (h3t : t 2 = chi42_3 x)
    {k : ℕ} (he : Even k) : t k < 0 := by
  have hx : 0 < x := by linarith
  obtain ⟨-, -, hp, hμ, hν1, hν0⟩ := QOU.Mass.BondRecurrence.bond_roots hx
  have hp' : muR x * nuR x = 1 := hp
  have hμ' : muR x < -1 := hμ
  have hν1' : -1 < nuR x := hν1
  have hν0' : nuR x < 0 := hν0
  have hs : muR x + nuR x = -(2 + x) := by simp only [muR, nuR]; ring
  have hcf := closed_form hs hp' ht (by linarith) (by linarith) (by linarith)
  have hk := hcf k
  have h0 := hcf 0
  simp only [pow_zero, mul_one] at h0
  set a := oneMode (muR x) (nuR x) t 0 / ((1 - muR x) * (1 - nuR x))
  set b := muMode (nuR x) t 0 / ((muR x - 1) * (muR x - nuR x))
  set c := nuMode (muR x) t 0 / ((nuR x - 1) * (nuR x - muR x))
  have hb : b < 0 := by
    have hd : muMode (nuR x) t 0 < 0 := by
      simp only [muMode, h1t, h2t, h3t]; exact pair42_muMode_neg hx rfl
    exact div_neg_of_neg_of_pos hd (mul_pos_of_neg_of_neg (by linarith) (by linarith))
  have hc : 0 < c := by
    have he0 : nuMode (muR x) t 0 < 0 := by
      simp only [nuMode, h1t, h2t, h3t]; exact nuMode_neg h1 h2
    exact div_pos_of_neg_of_neg he0 (mul_neg_of_neg_of_pos (by linarith) (by linarith))
  have hμk : 1 ≤ muR x ^ k := by
    rw [← he.pow_abs]; exact one_le_pow₀ (by rw [abs_of_neg (by linarith)]; linarith)
  have hνk : nuR x ^ k ≤ 1 := by
    rw [← he.pow_abs]
    exact pow_le_one₀ (abs_nonneg _) (by rw [abs_of_neg hν0']; linarith)
  have h1neg := chi42_1_neg h1
  rw [hk]
  nlinarith

/-- **No odd pair is confined on the window.** For real `q > 1` with `x = (q − q⁻¹)²` between the
pair edge `(√19 − 3)/2` and the nucleon edge `√3 − 1`, the `(4,2)` character `tr(P·Bᵐ)` is
negative for every odd `m`. -/
theorem pair42_all_odd_fail_window (q : ℝ) (hq : 1 < q)
    (hlo : (Real.sqrt 19 - 3) / 2 ≤ (q - q⁻¹) ^ 2) (hhi : (q - q⁻¹) ^ 2 ≤ Real.sqrt 3 - 1)
    {k : ℕ} (he : Even k) :
    Matrix.trace (pairPrefix q q⁻¹ * bondS6D2 q q⁻¹ ^ (k + 1)) < 0 := by
  have s19 : (87 / 20 : ℝ) ≤ Real.sqrt 19 := by
    rw [Real.le_sqrt (by norm_num) (by norm_num)]; norm_num
  have s3 : Real.sqrt 3 ≤ (7 / 4 : ℝ) := by
    rw [Real.sqrt_le_left (by norm_num)]; norm_num
  have h1 : 2 / 3 ≤ (q - q⁻¹) ^ 2 := by linarith
  have h2 : (q - q⁻¹) ^ 2 ≤ 3 / 4 := by linarith
  have hq0 : q ≠ 0 := by positivity
  have hqq : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0
  have ht := bondRec_of_cubic (bondCubic_S6D2 q hq0)
    (Matrix.traceLinearMap (Fin 9) ℝ ℝ) (pairPrefix q q⁻¹)
  have := all_odd_fail h1 h2 ht
    (by simpa only [Matrix.traceLinearMap_apply, zero_add] using pair42_trace_one q q⁻¹ hqq)
    (by simpa only [Matrix.traceLinearMap_apply] using pair42_trace_two q q⁻¹ hqq)
    (by simpa only [Matrix.traceLinearMap_apply] using pair42_trace_three q q⁻¹ hqq) he
  simpa only [Matrix.traceLinearMap_apply] using this

end QOU.Mass.PairOddWindow
