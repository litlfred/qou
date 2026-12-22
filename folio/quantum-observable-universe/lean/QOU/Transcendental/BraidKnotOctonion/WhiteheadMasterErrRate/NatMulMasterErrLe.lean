import QOU.Transcendental.BraidKnotOctonion.WhiteheadMasterErrRate.AbsLogTwoSinLe
import QOU.Transcendental.BraidKnotOctonion.WhiteheadMasterErrRate
import QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay

/-!
# `WhiteheadMasterErrRate`, step 6 of 6: `nat_mul_masterErr_le`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadMasterErrRate` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 nat_mul_masterErr_le
-/


namespace QOU.Knot.WhiteheadInner

open Real QOU.Knot.FigureEightVolume


/-- **Logarithmic rate of the master error.** `N · masterErr N ≤ 60 (1 + log N)` for `N ≥ 4`. -/
theorem nat_mul_masterErr_le {N : ℕ} (hN : 4 ≤ N) :
    (N : ℝ) * masterErr N ≤ 60 * (1 + Real.log N) := by
  have hpi := Real.pi_pos
  have hpi3 := Real.pi_lt_d2
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hN4 : (4 : ℝ) ≤ N := by exact_mod_cast hN
  have hL := abs_log_two_sin_le hN
  have hlogN : 0 ≤ Real.log N := Real.log_nonneg (by linarith)
  have hlog2 : Real.log 2 ≤ Real.log N := Real.log_le_log (by norm_num) (by linarith)
  set θ : ℝ := 2 * (π / N) with hθ
  have hθ0 : 0 < θ := by positivity
  have hθπ : θ ≤ π := by
    rw [hθ, mul_div_assoc', div_le_iff₀ hNpos]; nlinarith
  have hcl0 : 0 ≤ clausen θ := QOU.Knot.WhiteheadSaddle.clausen_nonneg hθ0.le hθπ
  have hcl := clausen_le_small hθ0.le hθπ
  have hlogθ : Real.log θ = Real.log 2 + Real.log π - Real.log N := by
    rw [hθ, Real.log_mul (by norm_num) (by positivity), Real.log_div hpi.ne' hNpos.ne']; ring
  rw [hlogθ] at hcl
  have hlog2p : 0 ≤ Real.log 2 := Real.log_nonneg (by norm_num)
  have hcl' : clausen θ ≤ θ * (1 + Real.log N) := by nlinarith
  have hNθ : (N : ℝ) * θ = 2 * π := by rw [hθ]; field_simp
  have hNh : (N : ℝ) * (π / N) = π := by field_simp
  unfold masterErr
  rw [← hθ, neg_div, abs_neg, abs_div, abs_of_nonneg hcl0, abs_two]
  have e1 : (N : ℝ) * (clausen θ / 2) ≤ π * (1 + Real.log N) := by
    have := mul_le_mul_of_nonneg_left hcl' hNpos.le
    rw [← mul_assoc, hNθ] at this
    linarith
  have e2 : (N : ℝ) * ((π / N) * |Real.log (2 * Real.sin (π / N))|) ≤ π * Real.log N := by
    rw [← mul_assoc, hNh]; exact mul_le_mul_of_nonneg_left hL hpi.le
  have e3 : (N : ℝ) * (7 * ((π / N) * (|Real.log (2 * Real.sin (π / N))| + Real.log 2)))
      ≤ 7 * π * (2 * Real.log N) := by
    rw [show (N : ℝ) * (7 * ((π / N) * (|Real.log (2 * Real.sin (π / N))| + Real.log 2)))
        = 7 * ((N : ℝ) * (π / N)) * (|Real.log (2 * Real.sin (π / N))| + Real.log 2) by ring, hNh]
    exact mul_le_mul_of_nonneg_left (by linarith) (by positivity)
  rw [mul_add, mul_add]
  nlinarith


end QOU.Knot.WhiteheadInner
