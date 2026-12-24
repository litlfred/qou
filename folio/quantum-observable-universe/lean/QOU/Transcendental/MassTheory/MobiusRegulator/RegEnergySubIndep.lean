import QOU.Transcendental.MassTheory.MobiusRegulator
import QOU.Transcendental.MassTheory.MobiusRegulator.BfhwRegulatorSubMsRegulatorEqNegFour

/-!
# `MobiusRegulator`, step 2 of 4: `regEnergy_sub_indep`

Split from `QOU.Transcendental.MassTheory.MobiusRegulator` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 regEnergy_sub_indep
-/


open Filter Topology intervalIntegral

namespace QOU.MobiusRegulator

variable {Γ : Type*}


/-- **Independence of the curve.**  If `R₁ − R₂ → c` at every length, the
energy difference is the same number for any two curves on which all four
limits exist. -/
theorem regEnergy_sub_indep (A : Γ → ℝ → ℝ) (L : Γ → ℝ) (R₁ R₂ : ℝ → ℝ → ℝ)
    (c : ℝ) (hR : ∀ ℓ, Tendsto (fun ε => R₁ ε ℓ - R₂ ε ℓ) (𝓝[>] 0) (𝓝 c))
    (γ γ' : Γ)
    (h₁ : ∃ E, Tendsto (fun ε => A γ ε - R₁ ε (L γ)) (𝓝[>] 0) (𝓝 E))
    (h₂ : ∃ E, Tendsto (fun ε => A γ ε - R₂ ε (L γ)) (𝓝[>] 0) (𝓝 E))
    (h₁' : ∃ E, Tendsto (fun ε => A γ' ε - R₁ ε (L γ')) (𝓝[>] 0) (𝓝 E))
    (h₂' : ∃ E, Tendsto (fun ε => A γ' ε - R₂ ε (L γ')) (𝓝[>] 0) (𝓝 E)) :
    regEnergy A L R₁ γ - regEnergy A L R₂ γ
      = regEnergy A L R₁ γ' - regEnergy A L R₂ γ' := by
  rw [regEnergy_sub A L R₁ R₂ c γ (hR _) h₁ h₂,
    regEnergy_sub A L R₁ R₂ c γ' (hR _) h₁' h₂']


end QOU.MobiusRegulator
