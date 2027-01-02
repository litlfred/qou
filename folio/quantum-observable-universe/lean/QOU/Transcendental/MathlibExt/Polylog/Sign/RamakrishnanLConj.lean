import QOU.Transcendental.MathlibExt.Polylog.Sign.PolylogConj

/-!
# `Sign`, step 7 of 23: `ramakrishnanL_conj`

One archimedean step of the sign theorem for polylogarithms; the overview is in `Sign.lean`.

Archimedean step: T2 ramakrishnanL_conj
-/

namespace Polylog
open Complex

/-- `L_m` commutes with complex conjugation. -/
theorem ramakrishnanL_conj (m : ℕ) (z : ℂ) :
    ramakrishnanL m (starRingEnd ℂ z) = starRingEnd ℂ (ramakrishnanL m z) := by
  simp only [ramakrishnanL, map_sum, map_mul, conj_ofReal, polylog_conj, RCLike.norm_conj]

end Polylog
