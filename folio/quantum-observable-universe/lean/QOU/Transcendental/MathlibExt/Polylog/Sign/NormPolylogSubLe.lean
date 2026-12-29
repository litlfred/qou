import QOU.Transcendental.MathlibExt.Polylog.Sign.NormTermSuccLe

/-!
# `Sign`, step 15 of 23: `norm_polylog_sub_le`

One archimedean step of the sign theorem for polylogarithms; the overview is in `Sign.lean`.

Archimedean step: T2 norm_polylog_sub_le
-/

namespace Polylog
open Complex

/-- For weight `≥ 3`, `Li_m(z)` is within `1/4` of `z` on the closed disc. -/
theorem norm_polylog_sub_le {m : ℕ} (hm : 3 ≤ m) {z : ℂ} (hz : ‖z‖ ≤ 1) :
    ‖polylog m z - z‖ ≤ 1 / 4 := by
  have hS := summable_term_of_norm_le hz (s := m) (by omega)
  have e : polylog m z - z = ∑' n, term m z (n + 1) := by
    rw [polylog_eq_tsum_term, hS.tsum_eq_zero_add]; simp [term]
  rw [e]
  exact tsum_of_norm_bounded hasSum_one_div_three_consecutive (norm_term_succ_le hm hz)

end Polylog
