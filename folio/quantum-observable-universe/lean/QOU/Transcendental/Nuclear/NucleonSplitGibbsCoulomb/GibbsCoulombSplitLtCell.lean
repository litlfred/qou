import QOU.Transcendental.Nuclear.NucleonSplitGibbsCoulomb
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# `NucleonSplitGibbsCoulomb`, step 2 of 4: `gibbs_coulomb_split_lt_cell`

Split from `QOU.Transcendental.Nuclear.NucleonSplitGibbsCoulomb` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 gibbs_coulomb_split_lt_cell
-/


namespace QOU.QBeta.NucleonSplitGibbsCoulomb


/-- Repulsion (`λ > 0`) lowers the split below the route-T cell `2E·log q`. -/
theorem gibbs_coulomb_split_lt_cell {q E lam c₀ t : ℝ} (hq : 0 < q) (ht : 0 < t)
    (hlam : 0 < lam) :
    gibbsMass E lam c₀ q⁻¹ t (-1 / 3) - gibbsMass E lam c₀ q t 0 < 2 * E * Real.log q := by
  rw [gibbs_coulomb_split_eq hq ht]
  linarith


end QOU.QBeta.NucleonSplitGibbsCoulomb
