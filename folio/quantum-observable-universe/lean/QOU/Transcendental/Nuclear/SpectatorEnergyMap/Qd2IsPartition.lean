import QOU.Transcendental.Nuclear.SpectatorEnergyMap.StateWeight
import QOU.Transcendental.Nuclear.SpectatorEnergyMap

/-!
# `SpectatorEnergyMap`, step 10 of 10: `qd2_is_partition`

Split from `QOU.Transcendental.Nuclear.SpectatorEnergyMap` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 qd2_is_partition
-/

set_option autoImplicit false


namespace QOU.QBeta.SpectatorEnergyMap

open Real


/-- **One strand:** `[2]_q = q + q⁻¹` is the partition function of the two weight states
`μ = ±1` at `β = ln q`. -/
theorem qd2_is_partition (q : ℝ) (hq : 0 < q) :
    Real.exp (-Real.log q * (-(1 : ℝ))) + Real.exp (-Real.log q * (-(-1 : ℝ))) = q + q⁻¹ := by
  have h1 := state_weight q hq 1
  have h2 := state_weight q hq (-1)
  push_cast at h1 h2
  rw [h1, h2, zpow_one, zpow_neg_one]

/-! ## Addendum 3: the tower factor and the reading of the cell

In the Gibbs reading a common factor of the partition function is a spectator. The tower
factor `T = 1/(1 − ℏ_q²)` and the shared lepton factor `L` both multiply `ε_n` and `ε_p`
alike, so neither enters the cell. -/


end QOU.QBeta.SpectatorEnergyMap
