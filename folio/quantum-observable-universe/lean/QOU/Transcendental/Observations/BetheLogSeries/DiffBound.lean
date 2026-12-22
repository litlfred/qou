import QOU.Transcendental.Observations.BetheLogSeries

/-!
# 1S Bethe-log series: `diff_bound`

One archimedean statement of `QOU.Observations.BetheLogSeries`, kept in its own module (transcendental
per-theorem strangler, owner card 2026-12-19). The definitions live in
`QOU.Transcendental.Observations.BetheLogSeries`; the ring lemmas in `QOU.Core.BetheLogSeriesAlgebra`.

Archimedean step: T2 diff_bound
-/

namespace QOU.Observations.BetheLogSeries

open Finset Real intervalIntegral

set_option maxHeartbeats 1000000 in
theorem diff_bound (n : ℕ) {y : ℝ} (hy0 : 0 ≤ y) (hy1 : y ≤ 1 / 2) :
    |gq (n + 1) y - psi ((n + 1 : ℕ) : ℝ) y|
      ≤ 768 * (qq y ^ (n + 1) * (y + y ^ 2 + ((n : ℝ) + 1) * y ^ 3)) := by
  have exp_T : ∀ (k : ℕ) {y : ℝ} (h1 : -1 < y) (h2 : y < 1), exp (-4 * ((k : ℝ) * T y)) = qq y ^ k := by
      intro k y h1 h2
      have a : 0 < 1 + y := by linarith
      have b : 0 < 1 - y := by linarith
      have e : -4 * ((k : ℝ) * T y) = k * (2 * log ((1 - y) / (1 + y))) := by
        rw [log_div b.ne' a.ne']; unfold T; ring
      rw [e, Real.exp_nat_mul, show (2 : ℝ) * log ((1 - y) / (1 + y)) = (2 : ℕ) * log ((1 - y) / (1 + y))
        by norm_num, Real.exp_nat_mul, exp_log (div_pos b a)]
      rfl

  have qq_bounds : ∀ {y : ℝ} (hy0 : 0 ≤ y) (hy1 : y ≤ 1 / 2), 0 ≤ qq y ∧ y ≤ 1 - qq y := by
      intro y hy0 hy1
      have a : 0 < 1 + y := by linarith
      refine ⟨by unfold qq; positivity, ?_⟩
      have : 1 - qq y = 4 * y / (1 + y) ^ 2 := by unfold qq; field_simp; ring
      rw [this, le_div_iff₀ (by positivity)]
      have : (1 + y) ^ 2 ≤ 4 := by nlinarith
      nlinarith

  have num_bound : ∀ {k y : ℝ} (hk : 1 ≤ k) (hy0 : 0 ≤ y) (hy1 : y ≤ 1 / 2), |y + k * y ^ 2 - (4 * k ^ 2 + 2) * y ^ 3 + 3 * k * y ^ 4
      + (2 * k ^ 2 + 1) * y ^ 5 - 2 * k * y ^ 6|
        ≤ y + k * y ^ 2 + 9 * k ^ 2 * y ^ 3 := by
      intro k y hk hy0 hy1
      have hk0 : 0 < k := by linarith
      -- monomial facts
      have y3 : 0 ≤ y ^ 3 := by positivity
      have e4 : y ^ 4 ≤ y ^ 3 / 2 := by
        have : y ^ 4 = y ^ 3 * y := by ring
        rw [this]; nlinarith
      have e5 : y ^ 5 ≤ y ^ 3 / 4 := by
        have : y ^ 5 = y ^ 3 * (y * y) := by ring
        rw [this]; nlinarith [mul_le_mul hy1 hy1 hy0 (by norm_num : (0:ℝ) ≤ 1/2)]
      have e6 : y ^ 6 ≤ y ^ 2 / 16 := by
        have : y ^ 6 = y ^ 2 * (y ^ 2 * y ^ 2) := by ring
        have h4 : y ^ 2 ≤ 1 / 4 := by nlinarith
        rw [this]; nlinarith [mul_le_mul h4 h4 (by positivity) (by norm_num : (0:ℝ) ≤ 1/4)]
      have p4 : 0 ≤ y ^ 4 := by positivity
      have p5 : 0 ≤ y ^ 5 := by positivity
      have p6 : 0 ≤ y ^ 6 := by positivity
      have k2 : 1 ≤ k ^ 2 := by nlinarith
      rw [abs_le]; constructor
      · nlinarith [mul_le_mul_of_nonneg_left e6 hk0.le, mul_nonneg hk0.le p4,
            mul_nonneg (by positivity : (0:ℝ) ≤ 2 * k ^ 2 + 1) p5,
            mul_nonneg (by nlinarith : (0:ℝ) ≤ 5 * k ^ 2 - 2) y3]
      · nlinarith [mul_le_mul_of_nonneg_left e4 hk0.le,
            mul_le_mul_of_nonneg_left e5 (by positivity : (0:ℝ) ≤ 2 * k ^ 2 + 1),
            mul_nonneg hk0.le p6, mul_nonneg hk0.le y3]

  have bracket_bound : ∀ {k y : ℝ} (hk : 1 ≤ k) (hy0 : 0 ≤ y) (hy1 : y ≤ 1 / 2), |k * (1 + y ^ 2 - 2 * k * y) / ((1 - y ^ 2) ^ 2 * (k - y)) - (1 - 2 * k * y)|
        ≤ 32 * (y / k + y ^ 2 + k * y ^ 3) := by
      intro k y hk hy0 hy1
      have hk0 : 0 < k := by linarith
      have hky : k / 2 ≤ k - y := by linarith
      have hy2 : 3 / 4 ≤ 1 - y ^ 2 := by nlinarith
      have hy2' : 9 / 16 ≤ (1 - y ^ 2) ^ 2 := by nlinarith
      have hd : 9 * k / 32 ≤ (1 - y ^ 2) ^ 2 * (k - y) := by nlinarith
      have hdpos : 0 < (1 - y ^ 2) ^ 2 * (k - y) := by linarith
      set num := y + k * y ^ 2 - (4 * k ^ 2 + 2) * y ^ 3 + 3 * k * y ^ 4
        + (2 * k ^ 2 + 1) * y ^ 5 - 2 * k * y ^ 6 with hnum_def
      have hR : k * (1 + y ^ 2 - 2 * k * y) / ((1 - y ^ 2) ^ 2 * (k - y)) - (1 - 2 * k * y)
          = num / ((1 - y ^ 2) ^ 2 * (k - y)) := by
        rw [eq_div_iff hdpos.ne', sub_mul, div_mul_cancel₀ _ hdpos.ne']
        rw [hnum_def]; ring
      have hnum := num_bound hk hy0 hy1
      have y3 : 0 ≤ y ^ 3 := by positivity
      rw [hR, abs_div, abs_of_pos hdpos, div_le_iff₀ hdpos]
      have hb : 0 ≤ y / k + y ^ 2 + k * y ^ 3 := by positivity
      calc |num| ≤ y + k * y ^ 2 + 9 * k ^ 2 * y ^ 3 := hnum
        _ ≤ 32 * (y / k + y ^ 2 + k * y ^ 3) * (9 * k / 32) := by
            have : y = y / k * k := by field_simp
            nlinarith [mul_nonneg y3 hk0.le, mul_nonneg (mul_nonneg y3 hk0.le) hk0.le,
              mul_nonneg (div_nonneg hy0 hk0.le) hk0.le, mul_nonneg (div_nonneg hy0 hk0.le) (by linarith : (0:ℝ) ≤ k - 1)]
        _ ≤ 32 * (y / k + y ^ 2 + k * y ^ 3) * ((1 - y ^ 2) ^ 2 * (k - y)) := by
            gcongr

  have abs_T_sub_le : ∀ {y : ℝ} (h : |y| < 1), |T y - y| ≤ |y| ^ 3 / (1 - |y|) := by
      intro y h
      have a := Real.abs_log_sub_add_sum_range_le h 2
      have b := Real.abs_log_sub_add_sum_range_le (x := -y) (by rwa [abs_neg]) 2
      simp only [sum_range_succ, sum_range_zero, abs_neg, sub_neg_eq_add] at a b
      norm_num at a b
      have e : T y - y = ((-y + y ^ 2 / 2 + log (1 + y)) - (y + y ^ 2 / 2 + log (1 - y))) / 2 := by
        unfold T; ring
      rw [e, abs_div, abs_two]
      have := abs_sub (-y + y ^ 2 / 2 + log (1 + y)) (y + y ^ 2 / 2 + log (1 - y))
      have hb : |-y + y ^ 2 / 2 + log (1 + y)| ≤ |y| ^ 3 / (1 - |y|) := by
        convert b using 2
      have ha : |y + y ^ 2 / 2 + log (1 - y)| ≤ |y| ^ 3 / (1 - |y|) := by
        convert a using 2
      linarith
  set K : ℝ := ((n + 1 : ℕ) : ℝ) with hKdef
  have hK : 1 ≤ K := by rw [hKdef]; push_cast; linarith [(Nat.cast_nonneg n : (0:ℝ) ≤ n)]
  have hKn : K = (n : ℝ) + 1 := by rw [hKdef]; push_cast; ring
  have hy2 : 3 / 4 ≤ 1 - y ^ 2 := by nlinarith
  have hy2p : 0 < 1 - y ^ 2 := by linarith
  have hKy : 0 < K - y := by linarith
  have hq0 : 0 ≤ qq y := (qq_bounds hy0 hy1).1
  have hpsi : psi K y = 16 * qq y ^ (n + 1) * (1 - 2 * (K * T y)) / (1 - y ^ 2) := by
    unfold psi; rw [hKdef, exp_T (n + 1) (by linarith) (by linarith)]
  have hg : gq (n + 1) y = 16 * qq y ^ (n + 1) * K * (1 + y ^ 2 - 2 * K * y)
      / ((1 - y ^ 2) ^ 3 * (K - y)) := by unfold gq; rw [hKdef]
  set Rb := K * (1 + y ^ 2 - 2 * K * y) / ((1 - y ^ 2) ^ 2 * (K - y)) - (1 - 2 * K * y) with hRb
  have hid : gq (n + 1) y - psi K y
      = 16 * qq y ^ (n + 1) / (1 - y ^ 2) * (Rb + 2 * K * (T y - y)) := by
    rw [hg, hpsi, hRb]; field_simp; ring
  have hR := bracket_bound hK hy0 hy1
  have hT : |T y - y| ≤ 2 * y ^ 3 := by
    have h := abs_T_sub_le (y := y) (by rw [abs_of_nonneg hy0]; linarith)
    rw [abs_of_nonneg hy0] at h
    calc |T y - y| ≤ y ^ 3 / (1 - y) := h
      _ ≤ y ^ 3 / (1 / 2) := by gcongr; linarith
      _ = 2 * y ^ 3 := by ring
  have hinner : |Rb + 2 * K * (T y - y)| ≤ 36 * (y + y ^ 2 + K * y ^ 3) := by
    have hyK : y / K ≤ y := div_le_self hy0 hK
    calc |Rb + 2 * K * (T y - y)| ≤ |Rb| + |2 * K * (T y - y)| := abs_add_le _ _
      _ = |Rb| + 2 * K * |T y - y| := by
          rw [abs_mul, abs_mul, abs_of_pos (by norm_num : (0:ℝ) < 2), abs_of_pos (by linarith : 0 < K)]
      _ ≤ 32 * (y / K + y ^ 2 + K * y ^ 3) + 2 * K * (2 * y ^ 3) := by
          gcongr
      _ ≤ 36 * (y + y ^ 2 + K * y ^ 3) := by nlinarith [mul_nonneg (by linarith : (0:ℝ) ≤ K) (pow_nonneg hy0 3)]
  have hfac : |16 * qq y ^ (n + 1) / (1 - y ^ 2)| ≤ 16 * qq y ^ (n + 1) * (4 / 3) := by
    rw [abs_of_nonneg (by positivity), div_le_iff₀ hy2p]
    have : 0 ≤ 16 * qq y ^ (n + 1) := by positivity
    nlinarith
  rw [hid, abs_mul, ← hKn]
  calc |16 * qq y ^ (n + 1) / (1 - y ^ 2)| * |Rb + 2 * K * (T y - y)|
      ≤ (16 * qq y ^ (n + 1) * (4 / 3)) * (36 * (y + y ^ 2 + K * y ^ 3)) :=
        mul_le_mul hfac hinner (abs_nonneg _) (by positivity)
    _ = 768 * (qq y ^ (n + 1) * (y + y ^ 2 + K * y ^ 3)) := by ring

end QOU.Observations.BetheLogSeries
