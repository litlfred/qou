import QOU.Transcendental.Nuclear.SpectatorEnergyMap.DictionaryBetaLtQuantumBeta
import QOU.Transcendental.Nuclear.SpectatorEnergyMap

/-!
# `SpectatorEnergyMap`, step 7 of 10: `same_weight_iff`

Split from `QOU.Transcendental.Nuclear.SpectatorEnergyMap` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 same_weight_iff
-/

set_option autoImplicit false


namespace QOU.QBeta.SpectatorEnergyMap

open Real


/-! ## Reconciling the two temperatures (pre-registration addendum 2)

Both corpus readings use the same Boltzmann weight `y`. Equal weights fix only the product
`β·E`, so two inverse temperatures describe one Gibbs state in two energy units. -/

/-- **One weight, two units.** `e^{−β₁E₁} = e^{−β₂E₂}` iff `E₂ = (β₁/β₂)·E₁`. -/
theorem same_weight_iff (β₁ β₂ E₁ E₂ : ℝ) (h₂ : β₂ ≠ 0) :
    Real.exp (-β₁ * E₁) = Real.exp (-β₂ * E₂) ↔ E₂ = β₁ / β₂ * E₁ := by
  rw [Real.exp_eq_exp]
  constructor
  · intro h
    field_simp
    linarith
  · intro h
    rw [h]
    field_simp


end QOU.QBeta.SpectatorEnergyMap
