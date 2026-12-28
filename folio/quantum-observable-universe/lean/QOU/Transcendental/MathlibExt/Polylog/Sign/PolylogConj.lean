import QOU.Transcendental.MathlibExt.Polylog.Sign.ImRamakrishnanLPos

/-!
# `Sign`, step 6 of 23: `polylog_conj`

One archimedean step of the sign theorem for polylogarithms; the overview is in `Sign.lean`.

Archimedean step: T2 polylog_conj
-/

namespace Polylog
open Complex

/-- `Li_s` commutes with complex conjugation. -/
theorem polylog_conj (s : ℕ) (z : ℂ) :
    polylog s (starRingEnd ℂ z) = starRingEnd ℂ (polylog s z) := by
  rw [polylog, polylog, conj_tsum]
  exact tsum_congr fun n => by simp

end Polylog
