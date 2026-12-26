import QOU.Transcendental.Nuclear.SpectatorEnergyMap
import QOU.Transcendental.Nuclear.SpectatorEnergyMap.Qd2IsPartition
import QOU.Transcendental.Nuclear.WeightSpaceNucleonReal

set_option autoImplicit false

/-!
# What the decay vertex must add (prereg Addendum 16)

Units `m_e = 1` (CAL-1). `E₀ = e0 q = 1/(q(q − 1))`. Energies under premise (G) and route T:
`E = −E₀ log(q^m · T)`.

* `lepton_cancels_cell` (placement C, premise L: ν has weight `+1`, e⁻ has `−1`, each a single
  strand with trace `1`): `(E_n − E_p) + (E_ν − E_e) = 0`. The vertex must supply all of `Q_β`.
* `qbeta_B_lt` (placement B: `E(e⁻) = 1`, `E(ν̄) ≥ 0`): `cell − 1 − E(ν̄) < 2/q − 1 < 1` for `q > 1`.
* `vertex_needed_B`: for any `Q ≥ 1`, `Q − (cell − 1 − E(ν̄)) > Q − (2/q − 1) > 0`.

No measured value appears here.

Archimedean step: T3 `lepton_cancels_cell`. The remaining 2 statement(s) of this file are one per module in the `BetaVertexBudget/` chain; import `QOU.Transcendental.Nuclear.BetaVertexBudget.VertexNeededB` for all of them.

-/

namespace QOU.QBeta.BetaVertexBudget

open QOU.QBeta.SpectatorEnergyMap QOU.QBeta.WeightSpaceNucleon

/-- Placement C: the lepton strand's weight step cancels the nucleon cell. -/
theorem lepton_cancels_cell (q T : ℝ) (hq : 0 < q) (hT : 0 < T) :
    (energy (e0 q) q T (-1) - energy (e0 q) q T 1)
      + (energy (e0 q) q 1 1 - energy (e0 q) q 1 (-1)) = 0 := by
  have h1 := np_eq_cell (e0 q) q T hq hT
  have h2 := np_eq_cell (e0 q) q 1 hq one_pos
  linarith


end QOU.QBeta.BetaVertexBudget
