import QOU.Transcendental.BraidsAndKnots.Flat2D.IsSol2CompOfEq

/-!
# `Flat2D`, step 6 of 15: `sR1_apply`

Split from `QOU.Transcendental.BraidsAndKnots.Flat2D` so that each module carries one archimedean step
(issue #12834). The file's overview is in `Flat2D.lean`.

Archimedean step: T1 sR1_apply
-/

set_option autoImplicit false
namespace QOU.KZ.Flat2D
open Set Filter Topology _root_.KZHolonomy
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

/-! ### Reference solution of a flat two-component connection -/

/-- `smulRight` against the first coordinate, as a continuous linear map. -/
noncomputable def sR1 : R →L[ℝ] (ℝ × ℝ →L[ℝ] R) :=
  ContinuousLinearMap.smulRightL ℝ (ℝ × ℝ) R (ContinuousLinearMap.fst ℝ ℝ ℝ)

/-- `smulRight` against the second coordinate, as a continuous linear map. -/
noncomputable def sR2 : R →L[ℝ] (ℝ × ℝ →L[ℝ] R) :=
  ContinuousLinearMap.smulRightL ℝ (ℝ × ℝ) R (ContinuousLinearMap.snd ℝ ℝ ℝ)

omit [CompleteSpace R] in
@[simp] theorem sR1_apply (x : R) (v : ℝ × ℝ) : sR1 x v = v.1 • x := rfl

end QOU.KZ.Flat2D
