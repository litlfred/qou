import Mathlib.Algebra.Order.Positive.Field
import Mathlib.Analysis.SpecialFunctions.Sqrt
import QOU.BringsSurface.BarReflectionGridSelection
import QOU.Core.BarReflectionGridSelectionReal

/-!
# `BarReflectionGridSelectionReal`, step 1 of 2: `sqrtPos_sq`

Split from `QOU.Transcendental.MassTheory.BarReflectionGridSelectionReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BarReflectionGridSelectionReal.lean`.

Archimedean step: T1 sqrtPos_sq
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

end QOU.Archimedean.BarReflectionGridSelectionReal
