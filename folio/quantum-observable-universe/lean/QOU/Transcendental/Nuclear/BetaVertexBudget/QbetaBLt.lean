import QOU.Transcendental.Nuclear.BetaVertexBudget
import QOU.Transcendental.Nuclear.SpectatorEnergyMap
import QOU.Transcendental.Nuclear.SpectatorEnergyMap.Qd2IsPartition
import QOU.Transcendental.Nuclear.WeightSpaceNucleonReal

/-!
# `BetaVertexBudget`, step 2 of 3: `qbeta_B_lt`

Split from `QOU.Transcendental.Nuclear.BetaVertexBudget` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 qbeta_B_lt
-/

set_option autoImplicit false


namespace QOU.QBeta.BetaVertexBudget

open QOU.QBeta.SpectatorEnergyMap QOU.QBeta.WeightSpaceNucleon


/-- Placement B without a vertex term: `Q_β < 2/q − 1 < 1` for every `q > 1`. -/
theorem qbeta_B_lt (q Eν : ℝ) (hq : 1 < q) (hν : 0 ≤ Eν) :
    2 * e0 q * Real.log q - 1 - Eν < 2 / q - 1 ∧ 2 / q - 1 < 1 := by
  have hb := (log_cell_bounds q hq).2
  have hq0 : 0 < q := by linarith
  refine ⟨by linarith, ?_⟩
  have : 2 / q < 2 := by rw [div_lt_iff₀ hq0]; linarith
  linarith


end QOU.QBeta.BetaVertexBudget
