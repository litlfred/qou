import QOU.Transcendental.Nuclear.NucleonSplitGibbsCoulomb.GibbsCoulombSplitPos
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# `NucleonSplitGibbsCoulomb`, step 4 of 4: `gibbs_coulomb_lambda_of_split`

Split from `QOU.Transcendental.Nuclear.NucleonSplitGibbsCoulomb` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 gibbs_coulomb_lambda_of_split
-/


namespace QOU.QBeta.NucleonSplitGibbsCoulomb


/-- **What `λ` must be for a given target split `Δ`**: `λ = 3·(2E·log q − Δ)`. Stated so the
required value can be compared with a derived one; it selects nothing. -/
theorem gibbs_coulomb_lambda_of_split {q E lam c₀ t Δ : ℝ} (hq : 0 < q) (ht : 0 < t)
    (h : gibbsMass E lam c₀ q⁻¹ t (-1 / 3) - gibbsMass E lam c₀ q t 0 = Δ) :
    lam = 3 * (2 * E * Real.log q - Δ) := by
  rw [gibbs_coulomb_split_eq hq ht] at h
  linarith


end QOU.QBeta.NucleonSplitGibbsCoulomb
