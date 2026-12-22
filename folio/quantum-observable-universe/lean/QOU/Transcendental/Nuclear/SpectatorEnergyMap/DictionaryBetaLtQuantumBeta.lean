import QOU.Transcendental.Nuclear.SpectatorEnergyMap.LogCellTowerLtTwo
import QOU.Transcendental.Nuclear.SpectatorEnergyMap

/-!
# `SpectatorEnergyMap`, step 6 of 10: `dictionary_beta_lt_quantum_beta`

Split from `QOU.Transcendental.Nuclear.SpectatorEnergyMap` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 dictionary_beta_lt_quantum_beta
-/

set_option autoImplicit false


namespace QOU.QBeta.SpectatorEnergyMap

open Real


/-! ## The scale as a temperature (pre-registration addendum 1)

Route T: `def:quantum-temperature` gives `k_B T_q = ℏ_q = (q−1)/q` in natural units, and
`def:information-speed-of-light` converts mass to energy with `c_q² = 1/(q−1)²`. With the CAL-1
mass unit `m_e`, `k_B T_q` in units of `m_e` is `c_q²·ℏ_q`. Route D: the `β = ln q` dictionary
(`QBetaEnergyDictionary.energyOf`) reads energies as `−ln y / ln q`. -/


/-- **The two corpus temperatures disagree.** For `1 < q < 2` the dictionary's inverse temperature
`ln q` is strictly below `def:quantum-temperature`'s `β_q = 1/ℏ_q = q/(q−1)`. -/
theorem dictionary_beta_lt_quantum_beta (q : ℝ) (hq : 1 < q) (hq2 : q < 2) :
    Real.log q < q / (q - 1) := by
  have hq0 : 0 < q := by linarith
  have h1 : Real.log q < q - 1 := by
    have := Real.log_lt_sub_one_of_pos hq0 (ne_of_gt hq); linarith
  have h2 : 1 < q / (q - 1) := by
    rw [lt_div_iff₀ (by linarith)]; linarith
  linarith


end QOU.QBeta.SpectatorEnergyMap
