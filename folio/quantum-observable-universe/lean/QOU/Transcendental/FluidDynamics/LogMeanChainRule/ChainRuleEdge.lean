import QOU.Transcendental.FluidDynamics.LogMeanChainRule
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# `LogMeanChainRule`, step 2 of 3: `chain_rule_edge`

Split from `QOU.Transcendental.FluidDynamics.LogMeanChainRule` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 chain_rule_edge
-/


namespace QOU.Transcendental.FluidDynamics.LogMean

variable {V E : Type*}


/-- **Exact discrete chain rule on every edge:** `L · d₀ log ρ = d₀ ρ`. -/
theorem chain_rule_edge (src tgt : E → V) (ρ : V → ℝ) (hρ : ∀ v, 0 < ρ v) (e : E) :
    edgeWeight src tgt ρ e * incidence src tgt (fun v => Real.log (ρ v)) e =
      incidence src tgt ρ e :=
  logMean_mul_log_sub (hρ _) (hρ _)


end QOU.Transcendental.FluidDynamics.LogMean
