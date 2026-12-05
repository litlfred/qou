import Mathlib.Algebra.Order.Positive.Field
import Mathlib.Analysis.SpecialFunctions.Sqrt
import QOU.BringsSurface.BarReflectionGridSelection
import QOU.Core.BarReflectionGridSelectionReal

/-!
# BarReflectionGridSelectionReal: the archimedean step

The algebraic part of this module lives in `QOU.Core.BarReflectionGridSelectionReal` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `sqrtPos_sq` (kept with it, because their statements or proofs are analytic or use it: `sqrtPos`, `grid_barInvariant_iff_unit_or_half`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 sqrtPos_sq
-/
namespace QOU.Archimedean.BarReflectionGridSelectionReal

open QOU.AlgebraicSubstrate.BarReflectionGridSelection

/-- The half-step: for positive `v`, the positive square root, with
`(sqrtPos v)² = v`. Discharges the `hw` hypothesis of the generic
classification at `v = q̃`, giving the class of `q̃^{1/2}`. -/
noncomputable def sqrtPos (v : PosReal) : PosReal :=
  ⟨Real.sqrt v.val, Real.sqrt_pos.mpr v.property⟩

theorem sqrtPos_sq (v : PosReal) : sqrtPos v ^ 2 = v := by
  apply Subtype.ext
  have h : (sqrtPos v ^ 2).val = (sqrtPos v).val ^ 2 := rfl
  rw [h]
  exact Real.sq_sqrt v.property.le

/-- **The archimedean two-point narrowing (unconditional).** A
theta-grid class `u · q̃^ℤ` in `ℝ_{>0}` is bar-invariant iff it is the
unit class or the half-step class `√q̃ · q̃^ℤ`. -/
theorem grid_barInvariant_iff_unit_or_half (u v : PosReal) :
    grid u⁻¹ v = grid u v ↔
      (grid u v = grid 1 v ∨ grid u v = grid (sqrtPos v) v) :=
  grid_barInvariant_classification u v (sqrtPos v) (sqrtPos_sq v)
    posReal_two_torsion_free

end QOU.Archimedean.BarReflectionGridSelectionReal
