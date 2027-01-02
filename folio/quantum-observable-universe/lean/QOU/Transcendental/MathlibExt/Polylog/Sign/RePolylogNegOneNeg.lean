import QOU.Transcendental.MathlibExt.Polylog.Sign.PolylogAddPolylogNeg

/-!
# `Sign`, step 18 of 23: `re_polylog_neg_one_neg`

One archimedean step of the sign theorem for polylogarithms; the overview is in `Sign.lean`.

Archimedean step: T2 re_polylog_neg_one_neg
-/

namespace Polylog
open Complex

/-- `Re Li_m(-1) < 0` for `m ≥ 3`. -/
theorem re_polylog_neg_one_neg {m : ℕ} (hm : 3 ≤ m) : (polylog m (-1)).re < 0 := by
  have := (abs_le.mp ((abs_re_le_norm _).trans
    (norm_polylog_sub_le hm (z := -1) (by simp)))).2
  rw [sub_re, neg_re, one_re] at this
  linarith

end Polylog
