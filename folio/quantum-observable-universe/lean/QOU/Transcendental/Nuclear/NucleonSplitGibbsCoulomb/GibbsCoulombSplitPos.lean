import QOU.Transcendental.Nuclear.NucleonSplitGibbsCoulomb.GibbsCoulombSplitLtCell
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# `NucleonSplitGibbsCoulomb`, step 3 of 4: `gibbs_coulomb_split_pos`

Split from `QOU.Transcendental.Nuclear.NucleonSplitGibbsCoulomb` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 gibbs_coulomb_split_pos
-/


namespace QOU.QBeta.NucleonSplitGibbsCoulomb


/-- The split stays positive while `λ < 6E·log q`. -/
theorem gibbs_coulomb_split_pos {q E lam c₀ t : ℝ} (hq : 0 < q) (ht : 0 < t)
    (hlam : lam < 6 * E * Real.log q) :
    0 < gibbsMass E lam c₀ q⁻¹ t (-1 / 3) - gibbsMass E lam c₀ q t 0 := by
  rw [gibbs_coulomb_split_eq hq ht]
  linarith


end QOU.QBeta.NucleonSplitGibbsCoulomb
