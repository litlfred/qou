import QOU.Transcendental.Nuclear.SpectatorEnergyMap.LogCell
import QOU.Transcendental.Nuclear.SpectatorEnergyMap

/-!
# `SpectatorEnergyMap`, step 3 of 10: `log_cell_pos_iff`

Split from `QOU.Transcendental.Nuclear.SpectatorEnergyMap` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 log_cell_pos_iff
-/

set_option autoImplicit false


namespace QOU.QBeta.SpectatorEnergyMap

open Real


/-- **Sign.** For `q > 1` the neutron side of the log cell is the higher one iff `c < 0`, i.e.
iff the map is decreasing (the free-energy form `−|c|·log`). -/
theorem log_cell_pos_iff (c d q t D : ℝ) (hq : 1 < q) (ht : 0 < t) (hD : 0 < D) :
    0 < (c * Real.log (epsN q t D) + d) - (c * Real.log (epsP q t D) + d) ↔ c < 0 := by
  rw [log_cell c d q t D (by linarith) ht hD]
  have hl : 0 < Real.log q := Real.log_pos hq
  constructor
  · intro h
    by_contra hc
    push_neg at hc
    nlinarith
  · intro hc
    nlinarith


end QOU.QBeta.SpectatorEnergyMap
