import QOU.Transcendental.MathlibExt.Polylog.Sign.RePolylogNegOneNeg

/-!
# `Sign`, step 19 of 23: `re_polylog_I_neg`

One archimedean step of the sign theorem for polylogarithms; the overview is in `Sign.lean`.

Archimedean step: T2 re_polylog_I_neg
-/

namespace Polylog
open Complex

/-- `Re Li_m(i) < 0` for `m ≥ 3`, by duplication from the value at `-1`. -/
theorem re_polylog_I_neg {m : ℕ} (hm : 3 ≤ m) : (polylog m I).re < 0 := by
  have h := congrArg re (polylog_add_polylog_neg (m := m) (by omega) (z := I) (by simp))
  have hc : polylog m (-I) = starRingEnd ℂ (polylog m I) := by rw [← polylog_conj, conj_I]
  have hr : (2 / 2 ^ m : ℂ) = ((2 / 2 ^ m : ℝ) : ℂ) := by push_cast; rfl
  rw [hc, add_re, conj_re, I_sq, hr, re_ofReal_mul] at h
  have := mul_neg_of_pos_of_neg (show (0 : ℝ) < 2 / 2 ^ m by positivity) (re_polylog_neg_one_neg hm)
  linarith

end Polylog
