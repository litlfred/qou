import QOU.Transcendental.MathlibExt.Polylog.Sign.NormPolylogSubLe

/-!
# `Sign`, step 16 of 23: `re_polylog_pos_of_quarter_lt`

One archimedean step of the sign theorem for polylogarithms; the overview is in `Sign.lean`.

Archimedean step: T2 re_polylog_pos_of_quarter_lt
-/

namespace Polylog
open Complex

/-- For weight `≥ 3`, `Re Li_m(z) > 0` on the closed disc wherever `Re z > 1/4`. -/
theorem re_polylog_pos_of_quarter_lt {m : ℕ} (hm : 3 ≤ m) {z : ℂ} (hz : ‖z‖ ≤ 1)
    (h : 1 / 4 < z.re) : 0 < (polylog m z).re := by
  have := (abs_le.mp ((abs_re_le_norm _).trans (norm_polylog_sub_le hm hz))).1
  rw [sub_re] at this
  linarith

end Polylog
