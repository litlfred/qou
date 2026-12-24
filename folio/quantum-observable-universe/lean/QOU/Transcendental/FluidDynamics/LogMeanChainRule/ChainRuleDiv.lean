import QOU.Transcendental.FluidDynamics.LogMeanChainRule.ChainRuleEdge
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# `LogMeanChainRule`, step 3 of 3: `chain_rule_div`

Split from `QOU.Transcendental.FluidDynamics.LogMeanChainRule` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 chain_rule_div
-/


namespace QOU.Transcendental.FluidDynamics.LogMean

variable {V E : Type*}


/-- **Exact discrete Nelson/Fokker–Planck identity:** `d₀ᵀ (L ⊙ d₀ log ρ) = (d₀ᵀ ∘ d₀) ρ`. -/
theorem chain_rule_div [Fintype E] [DecidableEq V]
    (src tgt : E → V) (ρ : V → ℝ) (hρ : ∀ v, 0 < ρ v) :
    incidenceAdj src tgt
        (fun e => edgeWeight src tgt ρ e * incidence src tgt (fun v => Real.log (ρ v)) e) =
      (incidenceAdj src tgt ∘ₗ incidence src tgt) ρ := by
  rw [LinearMap.comp_apply]
  congr 1
  funext e
  exact chain_rule_edge src tgt ρ hρ e


end QOU.Transcendental.FluidDynamics.LogMean
