import QOU.Transcendental.BraidKnotOctonion.KashaevSharpBand.LogKashaevSubVolBand
import QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic.ArgmaxAngleMem
import Mathlib.Analysis.Complex.ExponentialBounds

/-!
# `log ⟨4₁⟩_N = N·Vol(4₁)/2π + (3/2) log N` within a fixed constant

`log_kashaev_sub_vol_band` with its functions of `N` replaced by numbers: for `N ≥ 36` the
difference lies between `-3` and `4`. The limit of the difference is `-(1/4) log 3`
(`tendsto_kashaev_constant`).

Archimedean step: T2 log_kashaev_three_halves_band
-/

namespace QOU.Knot.FigureEightVolume

open Real

set_option maxHeartbeats 800000 in
/-- For `N ≥ 36`: `-3 ≤ log ⟨4₁⟩_N - N·Vol(4₁)/2π - (3/2) log N ≤ 4`. -/
theorem log_kashaev_three_halves_band {N : ℕ} (hN : 36 ≤ N) :
    -3 ≤ Real.log (kashaev N) - (N : ℝ) * VOL_4_1 / (2 * π) - 3 / 2 * Real.log N ∧
      Real.log (kashaev N) - (N : ℝ) * VOL_4_1 / (2 * π) - 3 / 2 * Real.log N ≤ 4 := by
  obtain ⟨hl, hu⟩ := log_kashaev_sub_vol_band hN
  have hπ3 := pi_gt_three
  have hπ4 := pi_lt_d2
  have hNR : (36 : ℝ) ≤ N := by exact_mod_cast hN
  have hN0 : (0 : ℝ) < N := by linarith
  have hh : 0 < π / N := by positivity
  have hh1 : π / N ≤ 7 / 80 := by rw [div_le_iff₀ hN0]; linarith
  have hhN : π / N * N = π := by field_simp
  obtain ⟨m1, m2⟩ := argmax_angle_mem (N := N) (by omega)
  have hs1 : 1 / 2 ≤ sin (saddleAngle N) := half_le_sin m1 m2
  have hs2 := sin_le_one (saddleAngle N)
  have hs0 : 0 < sin (saddleAngle N) := by linarith
  -- the square root of `N`
  set r := √(N : ℝ) with hr
  have hr2 : r ^ 2 = N := sq_sqrt hN0.le
  have hr6 : 6 ≤ r := le_sqrt_of_sq_le (by linarith)
  have hlr : Real.log r = Real.log N / 2 := log_sqrt hN0.le
  -- the centre
  have hcot : |cos (saddleAngle N) / sin (saddleAngle N)| ≤ 2 := by
    rw [abs_div, abs_of_pos hs0, div_le_iff₀ hs0]
    linarith [abs_cos_le_one (saddleAngle N)]
  have hc : Real.log N - (3 / 100) ≤ bandCentre N ∧ bandCentre N ≤ Real.log N + 7 / 10 + 3 / 100 := by
    have e : Real.log (2 * N * sin (saddleAngle N))
        = Real.log N + Real.log (2 * sin (saddleAngle N)) := by
      rw [← Real.log_mul hN0.ne' (by positivity)]; ring_nf
    have l0 : 0 ≤ Real.log (2 * sin (saddleAngle N)) := Real.log_nonneg (by linarith)
    have l1' : Real.log (2 * sin (saddleAngle N)) ≤ Real.log 2 :=
      Real.log_le_log (by linarith) (by linarith)
    have l1 : Real.log (2 * sin (saddleAngle N)) ≤ 7 / 10 := by linarith [Real.log_two_lt_d9]
    have hk : |π / (6 * N) * (cos (saddleAngle N) / sin (saddleAngle N))| ≤ 3 / 100 := by
      rw [abs_mul, abs_of_pos (by positivity)]
      have e2 : π / (6 * (N : ℝ)) = π / N / 6 := by field_simp
      rw [e2]
      nlinarith [abs_nonneg (cos (saddleAngle N) / sin (saddleAngle N))]
    rw [abs_le] at hk
    unfold bandCentre
    rw [e]
    constructor <;> linarith [hk.1, hk.2]
  -- the error
  have he : bandPeakErr N ≤ 1 / 5 := by
    have hk : (30 : ℝ) ≤ ((5 * N / 6 : ℕ) : ℝ) := by exact_mod_cast (by omega : 30 ≤ 5 * N / 6)
    have a1 : 1 / (144 * ((5 * N / 6 : ℕ) : ℝ) ^ 2) ≤ 1 / 100000 := by
      rw [div_le_iff₀ (by positivity)]; nlinarith
    have hsq : (π / N) ^ 2 ≤ 77 / 10000 := by nlinarith
    have a2 : (π / N) ^ 2 / (12 * sin (saddleAngle N) ^ 2) ≤ (π / N) ^ 2 / 3 := by
      apply div_le_div_of_nonneg_left (by positivity) (by norm_num); nlinarith
    have a3 : 2 * (N : ℝ) / π * (√3 * (π / N) ^ 2 / 2 + 4 * (π / N) ^ 3 / 6)
        = √3 * (π / N) + 4 / 3 * (π / N) ^ 2 := by field_simp; ring
    have h3 : √3 ≤ 17321 / 10000 := by
      rw [sqrt_le_left (by norm_num)]; norm_num
    have a4 : √3 * (π / N) ≤ (17321 / 10000) * (7 / 80) :=
      mul_le_mul h3 hh1 hh.le (by norm_num)
    unfold bandPeakErr
    rw [a3]
    linarith
  constructor
  · -- lower split point: `m ≥ √N / 4`
    have hm : r / 4 ≤ (bandLowerIndex N : ℝ) := by
      set m := bandLowerIndex N
      have h1 : N / 6 < (m + 1) * (m + 1) := Nat.lt_succ_sqrt (N / 6)
      have h2 : 2 ≤ m := Nat.le_sqrt.2 (by omega)
      have h3 : N < 6 * ((m + 1) * (m + 1)) := by omega
      have h3R : (N : ℝ) < 6 * (((m : ℝ) + 1) * (m + 1)) := by exact_mod_cast h3
      have h2R : (2 : ℝ) ≤ m := by exact_mod_cast h2
      have h4 : (r / 4) ^ 2 ≤ (m : ℝ) ^ 2 := by rw [div_pow, hr2]; nlinarith
      exact (le_abs_self _).trans (abs_le_of_sq_le_sq h4 (by linarith))
    have hlm := Real.log_le_log (by linarith) hm
    rw [Real.log_div (by linarith) (by norm_num), hlr,
      show (4 : ℝ) = 2 ^ 2 by norm_num, Real.log_pow] at hlm
    push_cast at hlm
    linarith [hc.1, Real.log_two_lt_d9]
  · -- the upper factor: `C_N ≤ 16 √N`
    have hw : ((bandUpperSplit N : ℕ) : ℝ) ≤ (18 / 25) * N := by
      have h : 3 * bandUpperSplit N ≤ 2 * N + 5 := by unfold bandUpperSplit; omega
      have : 3 * ((bandUpperSplit N : ℕ) : ℝ) ≤ 2 * N + 5 := by exact_mod_cast h
      linarith
    have hw0 : (0 : ℝ) ≤ (bandUpperSplit N : ℕ) := Nat.cast_nonneg _
    have hD : (N : ℝ) - 15 ≤ 6 * ((5 * N / 6 - bandUpperSplit N : ℕ) : ℝ) := by
      have h : N ≤ 6 * (5 * N / 6 - bandUpperSplit N) + 15 := by unfold bandUpperSplit; omega
      have : (N : ℝ) ≤ 6 * ((5 * N / 6 - bandUpperSplit N : ℕ) : ℝ) + 15 := by exact_mod_cast h
      linarith
    set w := ((bandUpperSplit N : ℕ) : ℝ)
    have hC : kashaevUpperConst N (bandUpperSplit N) ≤ 16 * r := by
      unfold kashaevUpperConst
      set d := ((5 * N / 6 - bandUpperSplit N : ℕ) : ℝ)
      have h3 : √3 ≤ 17321 / 10000 := by rw [sqrt_le_left (by norm_num)]; norm_num
      have h30 : 1 ≤ √3 := le_sqrt_of_sq_le (by norm_num)
      have b1 : w / (N : ℝ) ^ 2 ≤ 1 := by
        rw [div_le_one (by positivity)]; nlinarith
      have hdd : (67 / 10000) * (N : ℝ) ^ 2 ≤ d * (d - 1) := by nlinarith
      have hdd0 : 0 < d * (d - 1) := lt_of_lt_of_le (by positivity) hdd
      have b2 : w * (√3 * N) / (π * d * (d - 1)) ≤ 63 := by
        rw [mul_assoc, div_le_iff₀ (by positivity)]
        have : w * (√3 * N) ≤ (18 / 25) * N * ((17321 / 10000) * N) :=
          mul_le_mul hw (by nlinarith) (by positivity) (by positivity)
        nlinarith
      have b3 : √(√3 * N) ≤ 2 * r := by
        rw [sqrt_le_left (by positivity)]; nlinarith
      have b4 : √((N : ℝ) / √3) ≤ r := sqrt_le_sqrt (div_le_self hN0.le h30)
      linarith
    have hC4 : 4 ≤ kashaevUpperConst N (bandUpperSplit N) := by
      unfold kashaevUpperConst
      set d := ((5 * N / 6 - bandUpperSplit N : ℕ) : ℝ)
      have hd : 1 ≤ d := by nlinarith
      have : 0 ≤ w * (√3 * N) / (π * d * (d - 1)) :=
        div_nonneg (by positivity) (mul_nonneg (by positivity) (by linarith))
      have : 0 ≤ w / (N : ℝ) ^ 2 := by positivity
      have := sqrt_nonneg (√3 * (N : ℝ))
      have := sqrt_nonneg ((N : ℝ) / √3)
      linarith
    have hlC := Real.log_le_log (by linarith) hC
    rw [Real.log_mul (by norm_num) (by linarith), hlr,
      show (16 : ℝ) = 2 ^ 4 by norm_num, Real.log_pow] at hlC
    push_cast at hlC
    linarith [hc.2, Real.log_two_lt_d9]

end QOU.Knot.FigureEightVolume
