import QOU.Transcendental.MassTheory.CoordinationSurfaceDeficit
import QOU.Core.SurfaceExponentChainAlgebra
import Mathlib.Tactic

/-!
# `SurfaceExponentIsDimension`, step 1 of 5: `chain_is_dimension_one`

Split from `QOU.Transcendental.MassTheory.SurfaceExponentIsDimension` so that each module carries one archimedean step
(issue #12834). The file's overview is in `SurfaceExponentIsDimension.lean`.

Archimedean step: T3 chain_is_dimension_one
-/

namespace QOU.Mass.SurfaceExponentIsDimension

open QOU.Mass.CoordinationSurfaceDeficit

/-! ## The production chain, exactly -/

/-- The chain's law is the `d = 1` member of the family `B/A = a − b·A^(−1/d)`: taking
`a = ε`, `b = ε` and `1/d = 1` reproduces it exactly. -/
theorem chain_is_dimension_one (ε A : ℝ) (hA : 0 < A) :
    ε * bondCount 2 1 (A - 2) 2 / A = ε - ε * A ^ (-(1 : ℝ)) := by
  rw [chain_perNucleon ε A (ne_of_gt hA), Real.rpow_neg_one]
  ring

end QOU.Mass.SurfaceExponentIsDimension
