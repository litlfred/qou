import QOU.Transcendental.MathlibExt.Polylog.Sign.HasSumOneDivThreeConsecutive

/-!
# `Sign`, step 14 of 23: `norm_term_succ_le`

One archimedean step of the sign theorem for polylogarithms; the overview is in `Sign.lean`.

Archimedean step: T2 norm_term_succ_le
-/

namespace Polylog
open Complex

/-- For weight `≥ 3` the later terms of `Li_m` are dominated by `1/((n+1)(n+2)(n+3))`. -/
theorem norm_term_succ_le {m : ℕ} (hm : 3 ≤ m) {z : ℂ} (hz : ‖z‖ ≤ 1) (n : ℕ) :
    ‖term m z (n + 1)‖ ≤ 1 / (((n : ℝ) + 1) * (n + 2) * (n + 3)) := by
  rw [norm_term]
  refine (realTerm_le_inv (norm_nonneg z) hz m (n + 1)).trans ?_
  have h1 : (1 : ℝ) ≤ ((n + 1 + 1 : ℕ) : ℝ) := by exact_mod_cast Nat.succ_pos _
  refine (one_div_pow_le_one_div_pow_of_le h1 hm).trans ?_
  have hn : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  refine one_div_le_one_div_of_le (by positivity) ?_
  push_cast
  nlinarith

end Polylog
