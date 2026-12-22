import QOU.Transcendental.Nuclear.BarEvenForcesStationarity
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Tactic
import QOU.Core.BarEvenForcesStationarity

/-!
# `BarEvenForcesStationarity`, step 2 of 4: `zC_barEven`

Split from `QOU.Transcendental.Nuclear.BarEvenForcesStationarity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 zC_barEven
-/


namespace QOU.QBeta.BarEven

open Filter Topology


/-- **`z_C` is bar-even**, as an identity for every nonzero `u`. -/
theorem zC_barEven {u : ℝ} (hu : u ≠ 0) : zC u⁻¹ = zC u := by
  have h1 : u ^ 2 + 1 ≠ 0 := by positivity
  have h2 : (u⁻¹) ^ 2 + 1 ≠ 0 := by positivity
  unfold zC
  field_simp
  ring


end QOU.QBeta.BarEven
