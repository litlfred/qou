import QOU.Transcendental.Nuclear.SpectatorEnergyMap

/-!
# `SpectatorEnergyMap`, step 2 of 10: `log_cell`

Split from `QOU.Transcendental.Nuclear.SpectatorEnergyMap` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 log_cell
-/

set_option autoImplicit false


namespace QOU.QBeta.SpectatorEnergyMap

open Real


/-- **The log cell is `−2c·log q`, for every word, trace and normalisation.** -/
theorem log_cell (c d q t D : ℝ) (hq : 0 < q) (ht : 0 < t) (hD : 0 < D) :
    (c * Real.log (epsN q t D) + d) - (c * Real.log (epsP q t D) + d)
      = -2 * c * Real.log q := by
  have hP : 0 < epsP q t D := by unfold epsP; rw [Ring.inverse_eq_inv']; positivity
  rw [epsN_eq q t D (isUnit_iff_ne_zero.mpr hq.ne'), Ring.inverse_eq_inv', ← div_eq_mul_inv,
    Real.log_div hP.ne' (by positivity), Real.log_pow]
  push_cast
  ring


end QOU.QBeta.SpectatorEnergyMap
