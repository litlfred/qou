import QOU.Transcendental.MassTheory.SurfaceExponentIsDimension.ChainIsDimensionOne

/-!
# `SurfaceExponentIsDimension`, step 2 of 5: `chain_eq_perNucleonExp`

Split from `QOU.Transcendental.MassTheory.SurfaceExponentIsDimension` so that each module carries one archimedean step
(issue #12834). The file's overview is in `SurfaceExponentIsDimension.lean`.

Archimedean step: T3 chain_eq_perNucleonExp
-/

namespace QOU.Mass.SurfaceExponentIsDimension
open QOU.Mass.CoordinationSurfaceDeficit

/-! ## The exponent determines the dimension -/

/-- The per-nucleon law with surface exponent `p`: `B/A = a − b·A^(−p)`. For a compact
`d`-dimensional cluster `p = 1/d`. -/
noncomputable def perNucleonExp (a b p A : ℝ) : ℝ := a - b * A ^ (-p)

/-- The chain is `perNucleonExp ε ε 1`. -/
theorem chain_eq_perNucleonExp (ε A : ℝ) (hA : 0 < A) :
    ε * bondCount 2 1 (A - 2) 2 / A = perNucleonExp ε ε 1 A := by
  unfold perNucleonExp
  simpa using chain_is_dimension_one ε A hA

end QOU.Mass.SurfaceExponentIsDimension
