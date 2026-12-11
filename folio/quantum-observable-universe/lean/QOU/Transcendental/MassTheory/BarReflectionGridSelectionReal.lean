import QOU.Transcendental.MassTheory.BarReflectionGridSelectionReal.SqrtPosSq

/-!
# BarReflectionGridSelectionReal: the archimedean step

The algebraic part of this module lives in `QOU.Core.BarReflectionGridSelectionReal` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `sqrtPos_sq` (kept with it, because their statements or proofs are analytic or use it: `sqrtPos`, `grid_barInvariant_iff_unit_or_half`). Every declaration whose statement and proof are algebraic lives in Core.

The earlier steps of this file are a chain of modules under `BarReflectionGridSelectionReal/`, one
archimedean step each (issue #12834).

Archimedean step: T1 grid_barInvariant_iff_unit_or_half
-/

namespace QOU.Archimedean.BarReflectionGridSelectionReal
open QOU.AlgebraicSubstrate.BarReflectionGridSelection

/-- **The archimedean two-point narrowing (unconditional).** A
theta-grid class `u · q̃^ℤ` in `ℝ_{>0}` is bar-invariant iff it is the
unit class or the half-step class `√q̃ · q̃^ℤ`. -/
theorem grid_barInvariant_iff_unit_or_half (u v : PosReal) :
    grid u⁻¹ v = grid u v ↔
      (grid u v = grid 1 v ∨ grid u v = grid (sqrtPos v) v) :=
  grid_barInvariant_classification u v (sqrtPos v) (sqrtPos_sq v)
    posReal_two_torsion_free

end QOU.Archimedean.BarReflectionGridSelectionReal
