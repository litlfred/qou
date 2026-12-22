import QOU.Transcendental.Nuclear.SpectatorEnergyMap.SameWeightIff
import QOU.Transcendental.Nuclear.SpectatorEnergyMap

/-!
# `SpectatorEnergyMap`, step 8 of 10: `dictionary_unit`

Split from `QOU.Transcendental.Nuclear.SpectatorEnergyMap` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dictionary_unit
-/

set_option autoImplicit false


namespace QOU.QBeta.SpectatorEnergyMap

open Real


/-- **The dictionary's energy unit in units of `m_e`.** With `β_D = ln q` and `β_q = 1/ℏ_q`, one
dictionary unit is `(β_D/β_q)` natural units, i.e. `ℏ_q·ln q·c_q² = (E₀/m_e)·ln q`. -/
theorem dictionary_unit (q : ℝ) (hq : 1 < q) :
    Real.log q / (1 / ((q - 1) / q)) * (1 / (q - 1)) ^ 2 = e0 q * Real.log q := by
  unfold e0
  have h1 : q - 1 ≠ 0 := by linarith
  have h0 : q ≠ 0 := by linarith
  field_simp


end QOU.QBeta.SpectatorEnergyMap
