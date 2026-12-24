import QOU.Transcendental.Nuclear.BetaVertexBudget.QbetaBLt
import QOU.Transcendental.Nuclear.SpectatorEnergyMap
import QOU.Transcendental.Nuclear.SpectatorEnergyMap.Qd2IsPartition
import QOU.Transcendental.Nuclear.WeightSpaceNucleonReal

/-!
# `BetaVertexBudget`, step 3 of 3: `vertex_needed_B`

Split from `QOU.Transcendental.Nuclear.BetaVertexBudget` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 vertex_needed_B
-/

set_option autoImplicit false


namespace QOU.QBeta.BetaVertexBudget

open QOU.QBeta.SpectatorEnergyMap QOU.QBeta.WeightSpaceNucleon


/-- The vertex term needed under B for any comparison value `Q ≥ 1`. -/
theorem vertex_needed_B (q Eν Q : ℝ) (hq : 1 < q) (hν : 0 ≤ Eν) (hQ : 1 ≤ Q) :
    Q - (2 / q - 1) < Q - (2 * e0 q * Real.log q - 1 - Eν) ∧ 0 < Q - (2 / q - 1) := by
  obtain ⟨h1, h2⟩ := qbeta_B_lt q Eν hq hν
  exact ⟨by linarith, by linarith⟩


end QOU.QBeta.BetaVertexBudget
