import QOU.Transcendental.MassTheory.MobiusRegulator.RegEnergySubIndep
import QOU.Transcendental.MassTheory.MobiusRegulator.BfhwRegulatorSubMsRegulatorEqNegFour

/-!
# `MobiusRegulator`, step 3 of 4: `bfhw_minus_minimalSubtraction`

Split from `QOU.Transcendental.MassTheory.MobiusRegulator` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 bfhw_minus_minimalSubtraction
-/


open Filter Topology intervalIntegral

namespace QOU.MobiusRegulator

variable {Γ : Type*}


/-- **The classical "4" is the finite part of the BFHW regulator.**  For every
curve of positive length on which both regularized limits exist,
`E_BFHW(γ) = E_ms(γ) + 4`. -/
theorem bfhw_minus_minimalSubtraction (A : Γ → ℝ → ℝ) (L : Γ → ℝ) (γ : Γ)
    (hL : 0 < L γ)
    (h₁ : ∃ E, Tendsto (fun ε => A γ ε - bfhwRegulator ε (L γ)) (𝓝[>] 0) (𝓝 E))
    (h₂ : ∃ E, Tendsto (fun ε => A γ ε - msRegulator ε (L γ)) (𝓝[>] 0) (𝓝 E)) :
    regEnergy A L bfhwRegulator γ = regEnergy A L msRegulator γ + 4 := by
  have := regEnergy_sub A L bfhwRegulator msRegulator (-4) γ
    (bfhw_sub_ms_tendsto (L γ) hL) h₁ h₂
  linarith


end QOU.MobiusRegulator
